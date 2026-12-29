---
title: health-rs
description: health-rs Nix package.
---

# health-rs

One-shot system stats reporter. Prints a JSON snapshot of host, CPU, memory, disks, and temperatures to stdout.



## Usage

```bash
health-rs
```

Prints JSON like:

```json
{
  "hostname": "omen",
  "local_ip": "192.168.1.42",
  "uptime": "2 days, 04:13:07",
  "cpu_usage": "7.3%",
  "cpu_temperature": "48.0°C",
  "memory_usage": "31.5%",
  "disk_usage": { "/dev/nvme0n1p2": "42.0%" },
  "disk_temperature": { "/dev/nvme0n1": "38°C" },
  "last_seen": "2026-12-29T21:46:08.123Z"
}
```

Pipe it wherever you want - this tool does no networking itself.

## Notes

- CPU usage samples over ~1 second, so the command takes about that long to return.
- CPU temp tries `thermal_zone*` first, then `hwmon` (`coretemp`, `k10temp`, `zenpower`).
- Disk temps come from sysfs; NVMe and hwmon-backed SATA drives are both handled.
- Loop devices and device-mapper entries are filtered out of disk stats.
- Missing values are reported as `"N/A"` rather than failing the whole run.
- Uses `RUST_LOG` via `env_logger` for diagnostics.
