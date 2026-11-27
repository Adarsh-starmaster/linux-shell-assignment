# Assignment 1: Linux Shell Scripting and Git

**Author:** Adarsh Singh

Two Bash scripts:

| Script | What it does |
|--------|--------------|
| `sysinfo.sh` | Prints hostname, date and time, logged-in user, disk usage of `/`, memory usage, and the top 5 processes by memory. Also saves the output to `sysinfo_YYYY-MM-DD.txt`. |
| `log_report.sh` | Takes a web server log file and prints the total number of requests, the number of 404 errors, and the top 3 IP addresses. |

`access.log` is a sample log in Apache/Nginx format for testing.

## How to run

```bash
# clone this repo, then go into its folder
cd linux-shell-assignment
chmod +x sysinfo.sh log_report.sh   # only if they are not executable already

./sysinfo.sh
./log_report.sh access.log
```

## Sample output

### `./sysinfo.sh`

```
========== System Info ==========
Hostname       : Anonymous
Date & Time    : 2026-11-25 17:33:41
Logged-in user : adarsh

---------- Disk usage of / ----------
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  5.6G  951G   1% /

---------- Memory usage ----------
               total        used        free      shared  buff/cache   available
Mem:           3.5Gi       457Mi       2.7Gi       3.5Mi       457Mi       3.1Gi
Swap:          1.0Gi          0B       1.0Gi

---------- Top 5 processes by memory ----------
    PID USER     %MEM %CPU COMMAND
    195 root      0.9 23.8 snapd
    406 root      0.7 12.8 journalctl
    281 root      0.6 10.5 unattended-upgr
    190 redis     0.4 18.4 redis-server
     46 root      0.4  5.2 systemd-journal

Saved to /home/adarsh/linux-shell-assignment/sysinfo_2026-11-25.txt
```

### `./log_report.sh access.log`

```
========== Log Report: access.log ==========
Total requests : 15
404 errors     : 5

Top 3 IP addresses:
  192.168.1.10     5 requests
  10.0.0.5         4 requests
  192.168.1.11     3 requests
```

### `./log_report.sh` (no file given)

```
Usage: ./log_report.sh <logfile>
Example: ./log_report.sh access.log
```

## Bonus

- **Usage message:** `log_report.sh` prints a usage message and exits with code 1 if no file is given, and prints an error if the file does not exist.
- **Dated output file:** `sysinfo.sh` saves its output to `sysinfo_YYYY-MM-DD.txt` in the script's folder.
- **Cron, every hour:** run `crontab -e` and add this line (use your own path):

  ```
  0 * * * * /home/<user>/linux-shell-assignment/sysinfo.sh >/dev/null 2>&1
  ```

  `0 * * * *` means "at minute 0 of every hour". Check that it was added with `crontab -l`.

## Commands used

- `hostname`, `date`, `whoami`: system identity and time
- `df -h /`: disk usage of the root filesystem
- `free -h`: memory usage
- `ps -eo ... --sort=-%mem | head`: top processes by memory
- `wc -l`: count lines (requests)
- `awk '$9 == 404'`: filter by HTTP status code (field 9)
- `awk '{print $1}' | sort | uniq -c | sort -rn | head -3`: count and rank IPs
- `tee`: print to screen and write to a file at the same time
