#!/usr/bin/env python3
"""Looks for known vulnerabilities in what this repository ships.

  security_scan.py go [--changed-from REF] [--out DIR] [MODULE...]
      govulncheck on each Go module, against the standard library of the Go
      version its app is built with. Exit 1 when the code calls a vulnerable
      function.
  security_scan.py images APP
      Prints the images APP pulls when it runs (compose templates).
  security_scan.py image APP TRIVY_JSON [--image NAME] [--out DIR]
      Sorts a Trivy report into ours and upstream's (security-upstream.txt).
  security_scan.py report DIR --expect NAME...
      Writes the results in DIR as Markdown. Prints action=true|false and a
      fingerprint of what needs doing. A missing result needs doing too.

Exit code 2 means the check itself failed, never "vulnerable".
"""
import argparse
import datetime
import fnmatch
import hashlib
import json
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
UPSTREAM = ROOT / ".github" / "security-upstream.txt"
SEVERITIES = {"high": 1, "critical": 2}


def fail(message):
    print(f"::error::{message}", file=sys.stderr)
    sys.exit(2)


def run(cmd, **kw):
    return subprocess.run(cmd, text=True, capture_output=True, **kw)


def save(out, name, data):
    if out:
        Path(out).mkdir(parents=True, exist_ok=True)
        (Path(out) / f"{name}.json").write_text(json.dumps(data, indent=1))


# --- Go -------------------------------------------------------------------

def go_modules():
    listed = run(["git", "ls-files", "*go.mod"], cwd=ROOT, check=True).stdout
    return sorted(str(Path(p).parent) for p in listed.split())


def go_version(module):
    """The Go version in the Dockerfile of the app the module belongs to."""
    text = (ROOT / module.split("/")[0] / "Dockerfile").read_text()
    args = dict(re.findall(r"^ARG (\w+)=(\S+)", text, re.M))
    text = re.sub(r"\$\{(\w+)\}", lambda m: args.get(m[1], m[0]), text)
    found = set(re.findall(r"^FROM .*\bgolang:(\d+\.\d+\.\d+)", text, re.M))
    if len(found) != 1:
        fail(f"{module}: expected one golang version in the Dockerfile, found {sorted(found)}")
    return found.pop()


def objects(text):
    """govulncheck -format json prints JSON objects one after another."""
    decoder, at = json.JSONDecoder(), 0
    while True:
        while at < len(text) and text[at].isspace():
            at += 1
        if at == len(text):
            return
        value, at = decoder.raw_decode(text, at)
        yield value


def scan_module(module):
    version = go_version(module)
    env = dict(os.environ, GOTOOLCHAIN=f"go{version}")
    done = run(["govulncheck", "-format", "json", "./..."], cwd=ROOT / module, env=env)
    if done.returncode != 0:
        fail(f"{module}: govulncheck failed: {done.stderr.strip()[-600:]}")
    summaries, reached, complete = {}, {}, False
    for item in objects(done.stdout):
        complete = complete or "config" in item
        if "osv" in item:
            summaries[item["osv"]["id"]] = item["osv"].get("summary", "")
        finding = item.get("finding")
        # Only a finding with a function is code this module really calls.
        if finding and finding["trace"][0].get("function"):
            where = finding["trace"][0]
            reached[finding["osv"]] = {
                "id": finding["osv"],
                "package": where["module"],
                "installed": where.get("version", ""),
                "fixed": finding.get("fixed_version", ""),
            }
    if not complete:
        fail(f"{module}: govulncheck printed no result")
    for key, value in reached.items():
        value["summary"] = summaries.get(key, "")
    return version, [reached[k] for k in sorted(reached)]


def cmd_go(args):
    modules = args.module or go_modules()
    if args.changed_from:
        diff = run(["git", "diff", "--name-only", f"{args.changed_from}...HEAD"], cwd=ROOT, check=True)
        # Go files and the Dockerfile, which sets the Go version. Nothing else
        # in an app makes its Go code worse.
        files = [f for f in diff.stdout.split()
                 if re.search(r"(\.go|/go\.mod|/go\.sum)$|^[^/]+/Dockerfile$", f)]
        modules = [m for m in modules
                   if any(f.startswith(m + "/") or f == m.split("/")[0] + "/Dockerfile" for f in files)]
        if not modules:
            print("No Go module changed, nothing to check")
    bad = False
    for module in modules:
        version, found = scan_module(module)
        print(f"{module} (Go {version}): {len(found) or 'no'} reachable vulnerabilities")
        for v in found:
            bad = True
            print(f"::error::{module}: {v['id']} in {v['package']} {v['installed']}, "
                  f"fixed in {v['fixed'] or 'no release yet'}: {v['summary']}")
        save(args.out, "go-" + module.replace("/", "_"),
             {"kind": "go", "name": module, "go": version, "ours": found})
    return 1 if bad else 0


# --- Images ---------------------------------------------------------------

def cmd_images(args):
    app = ROOT / args.app
    build = (app / "build.yaml").read_text()
    values = dict(re.findall(r"^  (\w+):[ \t]*\"?([^\s\"#]+)", build, re.M))
    # The Dockerfile's ENV is what the app sees: v${HULY_VERSION}.
    dockerfile = (app / "Dockerfile").read_text()
    for name, value in re.findall(r"^ENV (\w+)=\"?([^\s\"]+)", dockerfile, re.M):
        values[name] = re.sub(r"\$\{(\w+)\}", lambda m: values.get(m[1], m[0]), value)
    images = set()
    for path in app.glob("rootfs/**/*compose*.y*ml*"):
        for image in re.findall(r"^\s*image:\s*[\"']?([^\s\"'#]+)", path.read_text(), re.M):
            image = re.sub(r"\$\{(\w+)\}", lambda m: values.get(m[1], m[0]), image)
            if "$" in image:
                fail(f"{path.name}: cannot tell what {image} is")
            images.add(image)
    print("\n".join(sorted(images)))
    return 0


def upstream_rules(app, today):
    rules = []
    for number, line in enumerate(UPSTREAM.read_text().splitlines(), 1):
        if not line.strip() or line.startswith("#"):
            continue
        fields = line.split(None, 4)
        if len(fields) != 5 or fields[2] not in SEVERITIES:
            fail(f"{UPSTREAM.name}:{number}: expected app, file, high|critical, date and reason")
        try:
            until = datetime.date.fromisoformat(fields[3])
        except ValueError:
            fail(f"{UPSTREAM.name}:{number}: {fields[3]} is not a date")
        if fields[0] in ("*", app) and today <= until:
            rules.append((fields[1], SEVERITIES[fields[2]]))
    return rules


def cmd_image(args):
    try:
        report = json.loads(Path(args.trivy_json).read_text())
    except (OSError, ValueError) as error:
        fail(f"{args.app}: no usable Trivy report: {error}")
    # An image with no OS packages at all was not read properly.
    if not report.get("Results"):
        fail(f"{args.app}: the Trivy report has no results")
    today = datetime.date.fromisoformat(os.environ.get("TODAY") or datetime.date.today().isoformat())
    rules = upstream_rules(args.app, today)
    ours, upstream = {}, {"HIGH": 0, "CRITICAL": 0}
    for result in report["Results"]:
        for v in result.get("Vulnerabilities") or []:
            level = SEVERITIES.get(v["Severity"].lower())
            if not level or not v.get("FixedVersion"):
                continue
            path = v.get("PkgPath") or ""
            if not path and result.get("Class") == "lang-pkgs":
                path = result["Target"]
            names = [n for n in (args.image, path) if n]
            if any(level <= worst and any(fnmatch.fnmatchcase(n, pattern) for n in names)
                   for pattern, worst in rules):
                upstream[v["Severity"]] += 1
                continue
            ours[(v["VulnerabilityID"], v["PkgName"], path)] = {
                "id": v["VulnerabilityID"], "severity": v["Severity"], "package": v["PkgName"],
                "installed": v.get("InstalledVersion", ""), "fixed": v["FixedVersion"],
                "path": path, "summary": v.get("Title", ""),
            }
    name = args.image or args.app
    found = [ours[k] for k in sorted(ours)]
    print(f"{name}: {len(found)} to fix here, upstream's: "
          f"{upstream['CRITICAL']} critical, {upstream['HIGH']} high")
    for v in found:
        print(f"  {v['severity']} {v['id']} {v['package']} {v['installed']} -> {v['fixed']} {v['path']}")
    save(args.out, "image-" + re.sub(r"[^\w.-]", "_", f"{args.app}-{args.image}" if args.image else args.app),
         {"kind": "image", "app": args.app, "name": name, "ours": found, "upstream": upstream})
    return 0


# --- Report ---------------------------------------------------------------

def cell(text):
    return str(text).replace("|", "\\|").replace("\n", " ").replace("@", "@\u200b")


def cmd_report(args):
    results = {p.stem: json.loads(p.read_text()) for p in sorted(Path(args.dir).rglob("*.json"))}
    missing = sorted(set(args.expect) - set(results))
    keys, lines = [f"missing {m}" for m in missing], []
    if missing:
        lines += ["### Could not be checked", "",
                  "The build or the scan failed. An app that cannot be built here "
                  "cannot be installed or updated on a device either.", ""]
        lines += [f"- `{m}`" for m in missing] + [""]
    todo = [r for r in results.values() if r["ours"]]
    if todo:
        lines += ["### To fix here", "", "| Where | Vulnerability | Package | Installed | Fixed in |",
                  "|---|---|---|---|---|"]
        rows = []
        for r in todo:
            for v in r["ours"]:
                keys.append(f"{r['name']} {v['id']} {v['package']}")
                where = f"`{r['name']}`" + (f" `{v['path']}`" if v.get("path") else "")
                level = f" ({v['severity'].lower()})" if v.get("severity") else ""
                rows.append("| " + " | ".join(cell(c) for c in (
                    where, v["id"] + level, v["package"], v["installed"], v["fixed"] or "no release yet")) + " |")
        # An issue holds 65,536 characters.
        lines += rows[:150]
        if len(rows) > 150:
            lines += ["", f"{len(rows) - 150} more are in the workflow run."]
        lines += [""]
    waiting = [r for r in results.values() if any(r.get("upstream", {}).values())]
    if waiting:
        lines += ["<details><summary>Waiting for an upstream release</summary>", "",
                  "| Image | Critical | High |", "|---|---|---|"]
        lines += [f"| `{r['name']}` | {r['upstream']['CRITICAL']} | {r['upstream']['HIGH']} |" for r in waiting]
        lines += ["", "</details>", ""]
    if not keys:
        lines = ["Nothing to fix here.", ""] + lines
    print("\n".join(lines))
    digest = hashlib.sha256("\n".join(sorted(set(keys))).encode()).hexdigest()[:16]
    output = f"action={'true' if keys else 'false'}\nfingerprint={digest}\n"
    if os.environ.get("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a") as handle:
            handle.write(output)
    print(output, file=sys.stderr, end="")
    return 0


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("go")
    p.add_argument("module", nargs="*")
    p.add_argument("--changed-from")
    p.add_argument("--out")
    p.set_defaults(run=cmd_go)
    p = sub.add_parser("images")
    p.add_argument("app")
    p.set_defaults(run=cmd_images)
    p = sub.add_parser("image")
    p.add_argument("app")
    p.add_argument("trivy_json")
    p.add_argument("--image", default="")
    p.add_argument("--out")
    p.set_defaults(run=cmd_image)
    p = sub.add_parser("report")
    p.add_argument("dir")
    p.add_argument("--expect", nargs="*", default=[])
    p.set_defaults(run=cmd_report)
    args = parser.parse_args()
    try:
        return args.run(args)
    except (OSError, KeyError, ValueError, subprocess.CalledProcessError) as error:
        fail(f"{args.command}: {type(error).__name__}: {error}")


if __name__ == "__main__":
    sys.exit(main())
