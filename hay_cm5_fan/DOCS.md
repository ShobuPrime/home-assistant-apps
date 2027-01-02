# HAY CM5 Fan Controller Documentation

## Overview

This app provides GPIO-based fan control for the Home Assistant Yellow with a Raspberry Pi CM5 compute module. It uses the libgpiod character device interface (`/dev/gpiochip0`) to control a fan connected to the Yellow's 10-pin GPIO header, with hysteresis-based thermal management to prevent rapid cycling. This avoids the legacy sysfs GPIO interface which is mounted read-only on modern HAOS.

In addition to fan control, the app automatically discovers and exposes **all hardware temperature sensors** (CPU, NVMe SSD, board sensors, etc.) as Home Assistant entities with full long-term statistics support for history graphs and dashboards.

## Hardware Wiring

### Yellow 10-Pin GPIO Header (Connector J11)

```
Pin 1 [3.3V]     Pin 2  [5V]       (Pin 1 = square pad on PCB)
Pin 3 [GPIO2]    Pin 4  [5V]
Pin 5 [GPIO3]    Pin 6  [GND]
Pin 7 [GPIO4]    Pin 8  [GPIO14]   <-- Fan PWM/enable signal
Pin 9 [GND]      Pin 10 [GPIO15]
```

Connect your fan:
- **Pin 4** (5V) -> Red wire (power)
- **Pin 6** (GND) -> Black wire (ground)
- **Pin 8** (GPIO14) -> Blue wire (PWM/enable signal)

### Tested Fan

This app has been tested and verified compatible with the [Seeed Studio Aluminum Alloy CNC Heat Sink with Fan for Raspberry Pi CM4](https://www.electromaker.io/shop/product/aluminum-alloy-cnc-heat-sink-with-fan-for-raspberry-pi-cm4-module) (SKU: 114070161) installed on the Home Assistant Yellow. Despite being marketed for CM4, this fan is physically and electrically compatible with the CM5 on the Yellow board when connected to the 10-pin GPIO header.

### GPIO Details

- GPIO14 is on `gpiochip0` (pinctrl-rp1), line 14
- Controlled via libgpiod character device (`/dev/gpiochip0`) — NOT the legacy sysfs interface
- The sysfs GPIO interface (`/sys/class/gpio/`) is mounted read-only on modern HAOS and cannot be used
- Control is on/off only (no hardware PWM on GPIO14)
- UART TX idles HIGH, so the fan runs by default as a failsafe even without this app

### HAOS 18.5 and later: the same pin, through the serial port

GPIO14 is also the transmit pin of the Yellow's first serial port. HAOS 18.5
ships a kernel that reserves such pins for their peripheral, so GPIO14 can no
longer be claimed as a GPIO: `gpioset` is refused and `gpioinfo` shows the line
as `consumer="kernel"`.

The app notices this at start and drives the pin through the serial port
(`/dev/ttyAMA0`) instead. Holding a serial "break" pulls the line low, which
switches the fan off; releasing it lets the line idle high, which is fan on.
Nothing is rewired and there is nothing to configure. The log says which way is
in use:

```
Driving the fan through /dev/ttyAMA0 instead: a serial break pulls the line low.
```

Nothing else on the Yellow uses that port. Older HAOS releases keep using the
GPIO as before.

## Configuration

### Option: `gpio_chip`

The GPIO character device name. Default: `gpiochip0`

This is the pinctrl-rp1 chip on the CM5. Use `gpioinfo` to list available chips and lines.

### Option: `gpio_line`

The GPIO line number on the chip. Default: `14` (GPIO14, Pin 8 on the Yellow 10-pin header).

Only change this if you've wired your fan to a different GPIO pin.

### Option: `temp_sensor_path`

Path to the CPU temperature sensor used for fan control decisions. Default: `/sys/class/hwmon/hwmon0/temp1_input`

The file contains temperature in millidegrees Celsius (e.g., `37500` = 37.5C). Only change this if your hwmon numbering differs. Note: all other temperature sensors are auto-discovered regardless of this setting.

### Option: `poll_interval`

How often to check CPU temperature, in seconds (1-60). Default: `5`

Lower values provide faster response but slightly more CPU overhead. 5 seconds is a good balance — temperature changes slowly.

### Option: `temperature_unit`

The unit used for the `temp_on`/`temp_off` thresholds and for the add-on's own logs/status table: `celsius` (default) or `fahrenheit`. Default: `celsius`

This does **not** change the Home Assistant entities — the temperature sensors are always published in native °C, and Home Assistant converts them to your dashboard's unit automatically based on your HA unit settings (the **Home Information** page, `/config/general`). You can also override the displayed unit per-entity in that entity's settings. So if your dashboard already shows °F, that's HA converting the °C value; set this option to `fahrenheit` only if you want to *enter the thresholds* and read the add-on log in °F.

### Option: `temp_on`

Temperature threshold to turn the fan ON, in the unit set by `temperature_unit` (30-90 °C / 86-194 °F). Default: `50`

When CPU temperature reaches or exceeds this value, the fan turns on.

### Option: `temp_off`

Temperature threshold to turn the fan OFF, in the unit set by `temperature_unit` (25-85 °C / 77-185 °F). Default: `33`

When CPU temperature drops to or below this value, the fan turns off. Must be lower than `temp_on` to create hysteresis.

### Option: `fan_mode`

Controls fan behavior:
- `auto` (default): Hysteresis-based thermal control using temp_on/temp_off thresholds
- `on`: Fan runs continuously regardless of temperature
- `off`: Fan is off regardless of temperature (use with caution — CPU may overheat)

### Option: `leave_on_at_shutdown`

Whether to leave the fan running when the app stops or restarts. Default: `true`

Recommended to leave this enabled. If set to `false`, the fan will turn off when the app stops, which could allow the CPU to overheat if the app isn't restarted promptly.

On HAOS 18.5 and later the fan runs whenever the app is stopped, whatever this is set to: through the serial port the fan can only be held off while the app is running.

### Option: `log_level`

- `trace`: Show every detail
- `debug`: Shows detailed debug information, and the status tables every minute instead of every hour
- `info`: Normal events (default)
- `warning`: Exceptional occurrences that are not errors
- `error`: Runtime errors
- `fatal`: Critical errors

## Home Assistant Entities

All entities are created with `state_class: measurement` and proper `device_class` attributes, which means:

- **History graphs**: Full historical data is automatically recorded and available in the History panel
- **Long-term statistics (LTS)**: HA computes hourly min/mean/max statistics, retained indefinitely
- **Statistics cards**: Use the Statistics Graph card to visualize trends over days, weeks, or months
- **Energy/Analytics**: Temperature data integrates with HA's analytics system

Entity states are published **retained**, so values appear immediately when Home Assistant subscribes (including after an HA restart) — even for entities that rarely change, such as the fan and the throttle/undervoltage binary sensors. Every entity also has an **availability** topic tied to the add-on, so when the add-on is stopped its entities show **Unavailable** rather than a stale value.

### Entity naming

Entity IDs are `<domain>.hay_cm5_<thing>` — for example `sensor.hay_cm5_processor_temperature`
and `binary_sensor.hay_cm5_fan`.

Home Assistant composes these from the MQTT **device name** ("HAY CM5") and the **entity name**
("Processor Temperature"); the discovery payload's `object_id` does not drive it, because these
entities carry a device and `has_entity_name`. That is why the entity names deliberately omit a
"CM5 " prefix — including it produced the doubled
`sensor.hay_cm5_fan_controller_cm5_processor_temperature` that earlier versions created.

Because they come from MQTT discovery, every entity has a **unique ID**, so it can be renamed,
hidden, or assigned to an area from the Home Assistant UI. Entities created by the REST fallback
cannot have unique IDs — which is the other reason the fallback is now a brief, self-correcting
state rather than something an unlucky boot can latch you into for a day.

### Primary Entities

#### `sensor.hay_cm5_processor_temperature`

- **Type**: Sensor
- **Device class**: temperature
- **State class**: measurement (enables LTS)
- **Unit**: C
- **State**: Current CPU temperature (e.g., `37.5`)
- **Updates**: Every poll cycle when value changes

#### `binary_sensor.hay_cm5_fan`

- **Type**: Binary sensor
- **Device class**: running
- **State**: `on` when fan is running, `off` when stopped
- **History**: Binary sensors are recorded in HA history by default — you can see exactly when the fan was on/off over time
- **Attributes**:
  - `temperature`: Current CPU temperature
  - `gpio`: GPIO number in use
  - `mode`: Current fan mode (auto/on/off)
  - `temp_on_threshold`: ON temperature threshold
  - `temp_off_threshold`: OFF temperature threshold

### Auto-Discovered Temperature Sensors

The app scans all `/sys/class/hwmon/` devices at startup and creates additional entities for every temperature sensor found. Common sensors on the Yellow with CM5:

- `sensor.hay_cm5_nvme_temperature` — NVMe SSD temperature (if present)
- `sensor.hay_cm5_io_controller_temperature` — RP1 I/O controller temperature
- Other sensors vary by hardware configuration

Each discovered sensor has:
- **Device class**: temperature
- **State class**: measurement (enables LTS)
- **Unit**: C
- **Source attribute**: Shows the hwmon path for identification

Check the app logs at startup to see which sensors were discovered and their entity IDs.

## Dashboard Examples

### Temperature History Graph (recommended)

Shows temperature trends over time with automatic min/mean/max statistics:

```yaml
type: history-graph
title: HAY System Temperatures
hours_to_show: 24
entities:
  - entity: sensor.hay_cm5_processor_temperature
    name: CPU
  - entity: sensor.hay_cm5_nvme_temperature
    name: NVMe SSD
```

### Statistics Graph Card (long-term trends)

Shows hourly/daily/weekly/monthly statistics — great for spotting thermal trends:

```yaml
type: statistics-graph
title: Temperature Trends (7 days)
period: day
stat_types:
  - mean
  - min
  - max
entities:
  - sensor.hay_cm5_processor_temperature
  - sensor.hay_cm5_nvme_temperature
```

### Mini Graph Card (requires HACS mini-graph-card)

Compact sparkline graph for a dashboard overview:

```yaml
type: custom:mini-graph-card
entities:
  - entity: sensor.hay_cm5_processor_temperature
    name: CPU
  - entity: sensor.hay_cm5_nvme_temperature
    name: NVMe
name: System Temperatures
hours_to_show: 12
points_per_hour: 12
line_width: 2
show:
  labels: true
  points: false
```

### Entities Card with Fan Status

```yaml
type: entities
title: HAY CM5 Cooling
entities:
  - entity: binary_sensor.hay_cm5_cpu_fan
    name: CPU Fan
    secondary_info: last-changed
  - entity: sensor.hay_cm5_processor_temperature
    name: CPU Temperature
  - entity: sensor.hay_cm5_nvme_temperature
    name: NVMe Temperature
```

### Gauge Card

```yaml
type: gauge
entity: sensor.hay_cpu_temperature
name: CPU Temperature
min: 20
max: 90
severity:
  green: 20
  yellow: 55
  red: 75
```

### Conditional Fan Alert Card

```yaml
type: conditional
conditions:
  - condition: numeric_state
    entity: sensor.hay_cpu_temperature
    above: 70
card:
  type: alert
  title: High CPU Temperature
  content: >
    CPU is at {{ states('sensor.hay_cm5_processor_temperature') }}C.
    Fan is {{ states('binary_sensor.hay_cm5_fan') }}.
```

## Example Automations

### High Temperature Alert

```yaml
automation:
  - alias: "HAY CM5 High Temperature Alert"
    trigger:
      - platform: numeric_state
        entity_id: sensor.hay_cpu_temperature
        above: 75
        for:
          minutes: 5
    action:
      - service: notify.mobile_app
        data:
          title: "CM5 Temperature Warning"
          message: >
            CPU temperature is {{ states('sensor.hay_cm5_processor_temperature') }}C
            with fan {{ states('binary_sensor.hay_cm5_fan') }}.
            NVMe: {{ states('sensor.hay_nvme_temperature') }}C
```

### NVMe Overheat Warning

```yaml
automation:
  - alias: "HAY NVMe Temperature Warning"
    trigger:
      - platform: numeric_state
        entity_id: sensor.hay_nvme_temperature
        above: 70
        for:
          minutes: 2
    action:
      - service: notify.mobile_app
        data:
          title: "NVMe Temperature Warning"
          message: "NVMe SSD temperature is {{ states('sensor.hay_nvme_temperature') }}C"
```

### Log Fan Runtime

Track how often the fan runs by recording state changes:

```yaml
automation:
  - alias: "HAY Fan State Changed"
    trigger:
      - platform: state
        entity_id: binary_sensor.hay_cm5_fan
    action:
      - service: logbook.log
        data:
          name: "CM5 Fan"
          message: "Fan turned {{ states('binary_sensor.hay_cm5_fan') }} at CPU {{ states('sensor.hay_cm5_processor_temperature') }}C"
```

## How Hysteresis Works

In `auto` mode, the fan uses hysteresis to prevent rapid on/off cycling:

1. Fan turns **ON** when temperature reaches `temp_on` (default 55C)
2. Fan stays **ON** as temperature drops
3. Fan turns **OFF** only when temperature drops to `temp_off` (default 45C)
4. Fan stays **OFF** as temperature rises
5. Cycle repeats from step 1

The 10C gap (default) between thresholds prevents the fan from toggling every few seconds when temperature hovers near a single threshold.

## Thermal Performance Reference

Based on testing with the CM5 on Home Assistant Yellow:
- **Fan ON**: ~37C steady state
- **Fan OFF**: Temperature climbs ~3C/min
- **No fan at all**: 80-82C under normal load

## Safety Features

- Fan starts ON at app startup (before thermal monitoring begins)
- Fan forced ON if temperature sensor file becomes unavailable
- Configurable option to leave fan ON at app shutdown
- UART TX pin idles HIGH, so the fan runs even without this app as a hardware failsafe
- Configuration validation prevents `temp_off >= temp_on` (would disable hysteresis)

## Security Considerations

- **Device access**: the app is given three devices and nothing else: `/dev/gpiochip0` (the GPIO), `/dev/ttyAMA0` (the serial port on the same pin) and `/dev/vcio` (firmware throttle flags).
- **AppArmor**: Custom profile restricts access to only GPIO character devices and hwmon sysfs paths

## Troubleshooting

### Fan Not Starting

**Symptoms:**
- App starts but fan doesn't spin
- Logs show gpioset errors or "GPIO chip device not found"

**Solutions:**
1. Verify wiring (Pin 4=5V, Pin 6=GND, Pin 8=GPIO14)
2. Check that `/dev/gpiochip0` exists: `ls -la /dev/gpiochip*`
3. Verify `gpio_chip` and `gpio_line` config values (default: `gpiochip0`, line `14`)
4. Check app logs for specific error messages

### "Cannot control the fan"

The app could neither claim the GPIO nor use the serial port. It leaves the
line alone, says so once, and tries again every five minutes. On the Yellow's
default wiring the fan keeps running in the meantime. The message names the
reason; the usual one is a `gpio_line` other than 14 on a pin the kernel has
reserved, which the serial port cannot drive.

### Temperature Sensor Not Found

**Symptoms:**
- Log shows "Temperature sensor not found"
- Fan stays ON permanently (failsafe)

**Solutions:**
1. Check the hwmon path: `cat /sys/class/hwmon/hwmon0/temp1_input`
2. Try other hwmon indices: `ls /sys/class/hwmon/`
3. Update `temp_sensor_path` in app config if needed

### NVMe or Other Sensors Not Appearing

**Symptoms:**
- Only CPU temperature entity created

**Solutions:**
1. Check app startup logs — all discovered sensors are listed
2. Verify hwmon devices exist: `ls /sys/class/hwmon/*/name`
3. Some devices may not expose temperature sensors via hwmon

### Fan Cycling Rapidly

**Symptoms:**
- Fan turns on and off every few seconds

**Solutions:**
1. Increase the gap between `temp_on` and `temp_off` (e.g., 60/40 instead of 55/45)
2. Increase `poll_interval` to reduce check frequency

### Entities Disappear After HA Restart

**Cause:** Supervisor API entities exist only while being actively updated by the app.

**Solution:** This is expected. The app re-creates them on startup. Ensure the app is set to `boot: auto`. Historical data in HA's recorder is preserved even when entities temporarily disappear.

## Important Notes

- This app is specific to the **Raspberry Pi CM5** on **Home Assistant Yellow**
- GPIO14's dedicated fan header (GPIO45 / `dtparam=cooling_fan`) is NOT used — it's not routed to the Yellow's 10-pin header
- Hardware PWM is not available on GPIO14 — control is on/off only
- Do NOT use the legacy sysfs GPIO interface (`/sys/class/gpio/`) — it is mounted read-only on modern HAOS
- Do NOT use device tree overlays — HAOS bootloader silently ignores them
- All temperature entities use `state_class: measurement` for automatic long-term statistics

## External Resources

- [Home Assistant Yellow Hardware](https://yellow.home-assistant.io/)
- [Raspberry Pi CM5 Datasheet](https://www.raspberrypi.com/documentation/computers/compute-module.html)
- [libgpiod Documentation](https://libgpiod.readthedocs.io/)
- [HA Long-Term Statistics](https://www.home-assistant.io/docs/configuration/state_object/#state_class)
