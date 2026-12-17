# Linux Health Monitor

A DevOps practice project: a Bash script that checks CPU load, memory and disk usage and warns when a limit is crossed. GitHub Actions runs ShellCheck and tests on every push.

## Run

```bash
./monitor.sh
DISK_LIMIT=90 ./monitor.sh
```

Exit code `0` means all checks are within limits, `1` means at least one warning.

## Schedule with cron

```
*/5 * * * * /path/to/monitor.sh >> /var/log/health.log 2>&1
```
