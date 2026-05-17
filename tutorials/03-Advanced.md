# Advanced: System Administration

## Module 5: User and Process Management

### User Commands

```bash
whoami                  # Current user
id                      # User ID and groups
sudo command            # Run as superuser
sudo -u user command    # Run as specific user
sudo -i                 # Switch to root shell
```

### Process Management

```bash
ps                      # List processes
ps aux                  # Detailed process list
ps aux | grep process   # Find specific process
top                     # Interactive process monitor
htop                    # Enhanced process monitor (install if needed)
kill PID                # Kill process by ID
kill -9 PID             # Force kill
killall process_name    # Kill by process name
```

### Background and Foreground

```bash
command &               # Run in background
fg                      # Bring to foreground
bg                      # Resume in background
jobs                    # List background jobs
Ctrl+Z                  # Suspend current process
```

## Module 6: System Information

### Basic System Info

```bash
uname                   # System information
uname -a                # All system information
lsb_release -a          # Linux version
hostnamectl             # Hostname and OS info
whoami                  # Current user
date                    # Current date and time
```

### Disk and Memory

```bash
df                      # Disk space usage
df -h                   # Human-readable format
du -sh directory/       # Directory size
free                    # Memory usage
free -h                 # Human-readable memory
lsblk                   # Block devices
```

### Network Information

```bash
ifconfig                # Network interfaces
ip addr                 # IP addresses
netstat -an             # Network connections
ss -tuln                # Socket statistics
ping hostname           # Test connectivity
traceroute hostname     # Trace route to host
nslookup hostname       # DNS lookup
```

## Module 7: Package Management

### Debian/Ubuntu Systems (apt)

```bash
apt update              # Update package list
apt upgrade             # Upgrade packages
apt install package     # Install package
apt remove package      # Remove package
apt search keyword      # Search packages
apt list --upgradable   # Show upgradable packages
```

### Red Hat/CentOS Systems (yum)

```bash
yum update              # Update packages
yum install package     # Install package
yum remove package      # Remove package
yum search keyword      # Search packages
yum list updates        # List available updates
```

## Module 8: System Logging

### Log Files

```bash
/var/log/syslog         # System logs (Ubuntu)
/var/log/messages       # System logs (CentOS)
/var/log/auth.log       # Authentication logs
/var/log/kern.log       # Kernel logs
```

### Viewing Logs

```bash
tail -f /var/log/syslog         # Follow system log
journalctl                      # View systemd logs
journalctl -u service_name      # Log for specific service
journalctl --since "1 hour ago" # Logs from last hour
dmesg | tail -20                # Last kernel messages
```

## Module 9: Scheduling Tasks

### Cron Jobs

Cron expression format:
```
minute hour day month weekday command
(0-59) (0-23) (1-31) (1-12) (0-7)
```

```bash
crontab -e              # Edit crontab
crontab -l              # List crontab
crontab -r              # Remove crontab
```

### Cron Examples

```bash
0 9 * * * /path/to/command           # Every day at 9 AM
*/5 * * * * /path/to/command         # Every 5 minutes
0 */4 * * * /path/to/command         # Every 4 hours
0 0 1 * * /path/to/command           # First day of month
0 0 * * 0 /path/to/command           # Every Sunday at midnight
```

## Module 10: System Monitoring

### Real-time Monitoring

```bash
top                     # Process monitoring
htop                    # Enhanced top
watch command           # Run command repeatedly
watch -n 2 'df -h'      # Check disk space every 2 seconds
```

### System Load

```bash
uptime                  # System uptime and load
cat /proc/loadavg       # Load average
```

## Practice Exercises

#### Exercise 1: Process Management
1. List all running processes
2. Find a specific process
3. Monitor system resources with top
4. Run a command in the background

#### Exercise 2: System Information
1. Check disk usage
2. Check memory usage
3. View network interfaces
4. Check system uptime

#### Exercise 3: Cron Jobs
1. Create a backup script
2. Schedule it to run daily
3. Verify it's scheduled
4. View cron logs

## Next Steps
- Explore advanced shell scripting
- Learn configuration management
- Study system security
