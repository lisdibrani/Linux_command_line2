# Intermediate: Advanced File Operations

## Module 2: Permissions and Ownership

### Understanding File Permissions

Linux uses a permission system with three categories:
- **Owner** (User) - u
- **Group** - g
- **Others** - o

Each category has three permissions:
- **Read** (r) - 4
- **Write** (w) - 2
- **Execute** (x) - 1

### Permission Display

```bash
-rw-r--r-- 1 user group 1234 May 17 10:30 file.txt
│││││││││  │ │    │     │    │   │   │      
-          └┬┘    │     │    │   │   └─ filename
file type  owner  group │    │   │
           perms  perms size date time
```

### chmod - Change Mode

Change file permissions using symbolic or numeric notation.

**Symbolic notation:**
```bash
chmod u+x file.txt        # Add execute for owner
chmod g-w file.txt        # Remove write for group
chmod o-r file.txt        # Remove read for others
chmod u+rwx,g+rx,o-rwx file.txt  # Multiple changes
chmod a+r file.txt        # Add read for all
```

**Numeric notation:**
```bash
chmod 755 file.txt        # rwxr-xr-x
chmod 644 file.txt        # rw-r--r--
chmod 700 directory/      # rwx------ (private)
chmod 777 file.txt        # rwxrwxrwx (everyone)
```

### chown - Change Owner

```bash
chown newuser file.txt              # Change owner
chown newuser:newgroup file.txt     # Change owner and group
chown -R newuser directory/         # Recursive change
```

### chgrp - Change Group

```bash
chgrp newgroup file.txt
chgrp -R newgroup directory/
```

## Module 3: Text Processing

### grep - Search Patterns

```bash
grep "pattern" file.txt             # Search for pattern
grep -i "pattern" file.txt          # Case-insensitive
grep -n "pattern" file.txt          # Show line numbers
grep -c "pattern" file.txt          # Count matches
grep -r "pattern" directory/        # Recursive search
grep -E "regex" file.txt            # Extended regex
grep -v "pattern" file.txt          # Invert match (exclude)
```

### sed - Stream Editor

```bash
sed 's/old/new/' file.txt           # Replace first on each line
sed 's/old/new/g' file.txt          # Replace all on each line
sed '5d' file.txt                   # Delete line 5
sed '1,5d' file.txt                 # Delete lines 1-5
sed -n '10,20p' file.txt            # Print lines 10-20
sed -i 's/old/new/g' file.txt       # Edit in place
```

### awk - Text Processing

```bash
awk '{print $1}' file.txt           # Print first column
awk -F: '{print $1}' file.txt       # Use colon as delimiter
awk '{sum+=$1} END {print sum}' file.txt   # Sum first column
awk 'NR==5' file.txt                # Print line 5
awk '$3 > 100' file.txt             # Print if column 3 > 100
```

## Module 4: Piping and Redirection

### Output Redirection

```bash
command > file.txt          # Redirect stdout (overwrite)
command >> file.txt         # Redirect stdout (append)
command 2> error.txt        # Redirect stderr
command 2>&1                # Redirect stderr to stdout
command > out.txt 2> err.txt   # Separate stdout and stderr
```

### Piping

```bash
cat file.txt | grep "pattern"
ls -la | sort -k9            # Sort by 9th column
ps aux | grep process_name
cat file.txt | wc -l          # Count lines
cat file.txt | head -5 | tail -2
```

### Practice Exercises

#### Exercise 1: Permissions
1. Create a file and set permissions to 644
2. Create a script file and make it executable (755)
3. Create a private directory (700)
4. Change file ownership

#### Exercise 2: Text Processing
1. Create a file with multiple lines
2. Search for specific patterns using grep
3. Replace text using sed
4. Extract columns using awk

#### Exercise 3: Piping
1. List files and pipe to sort
2. Count specific lines with grep and wc
3. Chain multiple commands together

## Next Steps
- Continue to [Advanced Topics](./03-Advanced.md)
- Master these fundamentals before moving forward
