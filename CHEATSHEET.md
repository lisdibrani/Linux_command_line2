# Linux Command Line Cheat Sheet

## File Operations

### Listing Files
```bash
ls                          # List files
ls -l                       # Long format with details
ls -la                      # Include hidden files
ls -lh                      # Human-readable sizes
ls -lS                      # Sort by size
ls -lt                      # Sort by date
```

### Navigating Directories
```bash
pwd                         # Print working directory
cd directory                # Change directory
cd ~                        # Home directory
cd -                        # Previous directory
cd ..                       # Parent directory
```

### Creating and Removing
```bash
mkdir dirname               # Create directory
mkdir -p a/b/c              # Create nested directories
rmdir dirname               # Remove empty directory
rm file                     # Delete file
rm -r directory             # Delete directory and contents
rm -f file                  # Force delete (no confirmation)
```

### Copying and Moving
```bash
cp file1 file2              # Copy file
cp -r dir1 dir2             # Copy directory
mv oldname newname          # Rename file
mv file directory/          # Move file to directory
```

### File Viewing
```bash
cat file                    # Display entire file
less file                   # View page by page
head -n 20 file             # First 20 lines
tail -n 20 file             # Last 20 lines
tail -f file                # Follow file (live updates)
```

---

## File Permissions

### Change Permissions
```bash
chmod u+x file              # Add execute for owner
chmod g-w file              # Remove write for group
chmod 644 file              # rw-r--r--
chmod 755 file              # rwxr-xr-x
chmod 700 file              # rwx------
chmod -R 755 dir/           # Recursive
```

### Change Owner
```bash
chown user file             # Change owner
chown user:group file       # Change owner and group
chown -R user:group dir/    # Recursive
```

---

## Text Processing

### Searching - grep
```bash
grep pattern file           # Search for pattern
grep -i pattern file        # Case-insensitive
grep -n pattern file        # Show line numbers
grep -c pattern file        # Count matches
grep -r pattern dir/        # Recursive search
grep -v pattern file        # Invert match (exclude)
grep -E "regex" file        # Extended regex
```

### Text Replacement - sed
```bash
sed 's/old/new/' file       # Replace first on each line
sed 's/old/new/g' file      # Replace all on each line
sed 's/old/new/2' file      # Replace second occurrence
sed '5d' file               # Delete line 5
sed '1,5d' file             # Delete lines 1-5
sed -n '10,20p' file        # Print lines 10-20
sed -i 's/old/new/g' file   # Edit in place
```

### Text Processing - awk
```bash
awk '{print $1}' file       # Print first column
awk -F: '{print $1}' file   # Use colon as delimiter
awk '{print NF}' file       # Print number of fields
awk 'NR==5' file            # Print line 5
awk '$3 > 100' file         # Print if column 3 > 100
awk '{sum+=$1} END {print sum}' file  # Sum values
```

### Other Utilities
```bash
sort file                   # Sort lines
sort -n file                # Numeric sort
sort -r file                # Reverse sort
uniq file                   # Remove duplicates
wc -l file                  # Count lines
wc -w file                  # Count words
cut -d: -f1 file            # Extract fields
```

---

## Redirection and Piping

### Output Redirection
```bash
command > file              # Redirect to file (overwrite)
command >> file             # Redirect to file (append)
command 2> errors           # Redirect stderr
command 2>&1                # Redirect stderr to stdout
command > out.txt 2> err.txt
```

### Piping
```bash
command1 | command2         # Pipe output to next command
cat file | grep pattern     # Search in file
ls | wc -l                  # Count files
cat file | sort | uniq      # Sort and remove duplicates
```

---

## System Information

### User and System Info
```bash
whoami                      # Current user
id                          # User ID and groups
uname -a                    # System information
hostname                    # Computer name
date                        # Current date/time
uptime                      # System uptime
```

### Disk and Memory
```bash
df                          # Disk space (all filesystems)
df -h                       # Disk space (human-readable)
du -sh directory            # Directory size
free                        # Memory usage
free -h                     # Memory (human-readable)
```

### Processes
```bash
ps                          # List processes
ps aux                      # Detailed process list
top                         # Interactive process monitor
kill PID                    # Kill process
kill -9 PID                 # Force kill
ps aux | grep process_name  # Find specific process
```

### Network
```bash
ifconfig                    # Network interfaces
ip addr                     # IP addresses
netstat -an                 # Network connections
ping hostname               # Test connectivity
nslookup hostname           # DNS lookup
traceroute hostname         # Trace route
```

---

## File Search

### Finding Files
```bash
find . -name "*.txt"        # Find by filename
find . -type f              # Find all files
find . -type d              # Find all directories
find . -size +10M           # Find files larger than 10M
find . -mtime -7            # Modified in last 7 days
locate filename             # Quick search (if updatedb ran)
```

---

## Archive Operations

### Compression
```bash
tar -cf archive.tar files   # Create tar archive
tar -czf archive.tar.gz files  # Create compressed tar
tar -xf archive.tar         # Extract tar
tar -xzf archive.tar.gz     # Extract compressed tar

zip archive.zip files       # Create zip
unzip archive.zip           # Extract zip

gzip file                   # Compress file
gunzip file.gz              # Uncompress file
```

---

## Package Management

### Debian/Ubuntu (apt)
```bash
apt update                  # Update package list
apt upgrade                 # Upgrade packages
apt install package         # Install package
apt remove package          # Remove package
apt search keyword          # Search packages
```

### Red Hat/CentOS (yum)
```bash
yum update                  # Update packages
yum install package         # Install package
yum remove package          # Remove package
yum search keyword          # Search packages
```

---

## Environment Variables

### Common Variables
```bash
$HOME                       # Home directory
$USER                       # Current username
$PATH                       # Executable search paths
$PWD                        # Current directory
$SHELL                      # Current shell
$LANG                       # Language settings
```

### Managing Variables
```bash
echo $VARIABLE              # Display variable
export VAR=value            # Set environment variable
unset VAR                   # Unset variable
env                         # Display all variables
```

---

## Keyboard Shortcuts

### Terminal Navigation
```
Ctrl+A      Go to beginning of line
Ctrl+E      Go to end of line
Ctrl+R      Search command history
Ctrl+L      Clear screen
Ctrl+U      Clear from cursor to beginning
Ctrl+K      Clear from cursor to end
Ctrl+C      Cancel command
Ctrl+Z      Suspend command
```

### History
```bash
history                     # Show command history
!!                          # Repeat last command
!n                          # Run command n from history
!string                     # Run last command starting with string
```

---

## Useful Combinations

### File Operations
```bash
# Find and delete files
find . -name "*.log" -delete

# Count files by type
find . -type f | sed 's/.*\.//' | sort | uniq -c

# Find large files
find . -size +100M -type f
```

### Text Processing
```bash
# Replace in multiple files
sed -i 's/old/new/g' *.txt

# Extract specific lines
sed -n '10,20p' file.txt

# Count word frequency
cat file.txt | tr ' ' '\n' | sort | uniq -c | sort -rn
```

### System Monitoring
```bash
# Monitor process
ps aux | grep process_name

# Check disk usage by directory
du -sh * | sort -hr

# Monitor network
watch 'netstat -an | grep ESTABLISHED'
```

---

## Tips and Tricks

1. **Use wildcards**: `*.txt`, `file[0-9].txt`
2. **Tab completion**: Press Tab to auto-complete
3. **Command history**: Use arrow keys or Ctrl+R
4. **Pipes**: Chain commands together with |
5. **Redirection**: Redirect output with >, >>
6. **Background jobs**: Add & to run in background
7. **Help**: Use `man command` for documentation
8. **Aliases**: Create shortcuts with `alias name='command'`

---

## Common File Locations

```bash
/etc/passwd                 # User accounts
/etc/group                  # Group information
/home                       # User home directories
/tmp                        # Temporary files
/var/log                    # System logs
/root                       # Root home directory
/usr/bin                    # User programs
/usr/local/bin              # Local programs
```

---

**Last Updated:** May 17, 2026

For more help, visit your system's man pages: `man command`
