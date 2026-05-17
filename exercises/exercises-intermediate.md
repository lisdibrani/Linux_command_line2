# Intermediate Practice Exercises

## Exercise Set 1: Text Processing with grep, sed, and awk

### Exercise 1.1: Using grep
```bash
# Create sample data
cat > users.txt << EOF
john:1001:john@example.com
jane:1002:jane@example.com
bob:1003:bob@example.com
alice:1004:alice@example.com
charlie:1005:charlie@example.com
EOF

# 1. Find all users with "a" in their name
grep "a" users.txt

# 2. Find users with IDs greater than 1002 (hint: use ^)
grep -E ":(100[3-9]|10[1-9][0-9]):" users.txt

# 3. Count how many users are in the file
grep -c ":" users.txt

# 4. Show line numbers
grep -n "alice" users.txt

# 5. Invert match (find users without 'j')
grep -v "j" users.txt
```

---

### Exercise 1.2: Using sed
```bash
# Sample file
cat > text.txt << EOF
The quick brown fox
The lazy dog
The red bird
EOF

# 1. Replace first "The" with "A"
sed 's/The/A/' text.txt

# 2. Replace all instances
sed 's/The/A/g' text.txt

# 3. Delete lines containing "lazy"
sed '/lazy/d' text.txt

# 4. Print only line 2
sed -n '2p' text.txt

# 5. Replace and save to new file
sed 's/The/A/g' text.txt > text_modified.txt
```

---

### Exercise 1.3: Using awk
```bash
# Create structured data
cat > data.txt << EOF
John 85 92 88
Jane 90 88 95
Bob 78 82 80
Alice 92 95 94
EOF

# 1. Print first column (names)
awk '{print $1}' data.txt

# 2. Print name and first score
awk '{print $1, $2}' data.txt

# 3. Calculate average of scores (columns 2-4)
awk '{avg=($2+$3+$4)/3; print $1, avg}' data.txt

# 4. Find entries with first score > 85
awk '$2 > 85 {print $1, $2}' data.txt

# 5. Print with custom separator
awk '{print $1 ":" $2 ":" $3 ":" $4}' data.txt
```

---

## Exercise Set 2: Piping and Redirection

### Exercise 2.1: Basic Piping
```bash
# Create sample file
cat > numbers.txt << EOF
5
2
8
1
9
3
7
EOF

# 1. Sort numbers
cat numbers.txt | sort -n

# 2. Sort and display highest 3
cat numbers.txt | sort -nr | head -3

# 3. Sort and count unique
cat numbers.txt | sort | uniq | wc -l

# 4. Pipe through multiple commands
cat numbers.txt | sort -n | tail -5 | head -2
```

---

### Exercise 2.2: Output Redirection
```bash
# 1. Redirect stdout to file
echo "Hello World" > output.txt

# 2. Append to file
echo "Second line" >> output.txt

# 3. Redirect stderr
ls nonexistent 2> errors.txt

# 4. Redirect both stdout and stderr
ls nonexistent 2>&1 > output_and_errors.txt

# 5. Discard output
ls nonexistent 2> /dev/null
```

---

### Exercise 2.3: Complex Piping
```bash
# Create sample log file
cat > sample.log << EOF
2024-05-15 ERROR User login failed
2024-05-15 INFO User logout
2024-05-15 ERROR Database connection lost
2024-05-15 INFO Backup completed
2024-05-15 ERROR Disk space low
EOF

# 1. Find all errors
grep "ERROR" sample.log

# 2. Count errors
grep "ERROR" sample.log | wc -l

# 3. Extract just the time and message
grep "ERROR" sample.log | awk '{print $1, $2, $4, $5}'

# 4. Sort by timestamp and show latest errors
sort sample.log | grep "ERROR" | tail -2
```

---

## Exercise Set 3: File Permissions in Depth

### Exercise 3.1: Permission Combinations
```bash
# Create test file
touch test.txt

# 1. Read and Write for owner, read for others (644)
chmod 644 test.txt
ls -l test.txt

# 2. Full permissions for owner, read for group and others (744)
chmod 744 test.txt
ls -l test.txt

# 3. Full permissions for everyone (777)
chmod 777 test.txt
ls -l test.txt

# 4. Owner read/write, group read, others nothing (640)
chmod 640 test.txt
ls -l test.txt

# 5. Only owner can access (700)
chmod 700 test.txt
ls -l test.txt
```

---

### Exercise 3.2: Directory Permissions
```bash
# Create test directory
mkdir test_dir

# 1. Standard directory permissions (755)
chmod 755 test_dir
ls -ld test_dir

# 2. Private directory (700)
chmod 700 test_dir
ls -ld test_dir

# 3. Shared directory with restrictions (750)
chmod 750 test_dir
ls -ld test_dir

# 4. Recursive permission change
mkdir -p group_dir/subdir/nested
chmod -R 755 group_dir
ls -lR group_dir
```

---

## Challenge Exercises

### Challenge 1: Log Analysis
```bash
# Create sample log file
cat > server.log << EOF
2024-05-15 10:15:23 GET /index.html 200 1234
2024-05-15 10:16:45 POST /api/login 401 567
2024-05-15 10:17:10 GET /images/logo.png 200 5678
2024-05-15 10:18:22 GET /api/data 500 456
2024-05-15 10:19:15 DELETE /api/user 403 789
EOF

# Tasks:
# 1. Find all failed requests (status != 200)
grep -v " 200 " server.log

# 2. Count requests by type (GET, POST, DELETE)
echo "GET: $(grep -c GET server.log)"
echo "POST: $(grep -c POST server.log)"
echo "DELETE: $(grep -c DELETE server.log)"

# 3. Find requests with large responses (>1000 bytes)
awk '$NF > 1000' server.log

# 4. Extract time and endpoint
awk '{print $1, $2, $3, $4}' server.log
```

---

### Challenge 2: Data Processing
```bash
# Create CSV-like data
cat > employees.txt << EOF
name:department:salary
John:Sales:50000
Jane:IT:65000
Bob:Sales:48000
Alice:IT:70000
Charlie:HR:55000
EOF

# Tasks:
# 1. Display employees in IT department
grep "IT" employees.txt

# 2. Extract names and salaries
awk -F: '{print $1 ":" $3}' employees.txt

# 3. Find employees earning more than 55000
awk -F: '$3 > 55000 {print $1}' employees.txt

# 4. Create a formatted report
awk -F: 'NR>1 {printf "%-15s %-15s $%s\n", $1, $2, $3}' employees.txt
```

---

## Solutions

### Exercise 1.1 Solutions
```bash
# Find users with "a"
grep "a" users.txt

# Count users
grep -c ":" users.txt  # Returns: 5

# Show line numbers
grep -n "alice" users.txt  # Returns: 4:alice:1004:alice@example.com

# Invert match
grep -v "j" users.txt
```

### Challenge 1 Solution
```bash
# Failed requests
grep -v " 200 " server.log

# Count by type
echo "GET: $(grep -c " GET " server.log)"
echo "POST: $(grep -c " POST " server.log)"

# Large responses
awk '$NF > 1000' server.log

# Extract fields
awk '{print $1, $2, $3, $4}' server.log
```

---

## Tips for These Exercises

1. **Create test data first** - Use cat with heredocs (<<EOF)
2. **Test step by step** - Don't chain commands initially
3. **Use man pages** - `man grep`, `man sed`, `man awk`
4. **Experiment with pipes** - Try different combinations
5. **Save useful commands** - Create a personal cheat sheet
6. **Performance matters** - Grep is faster than awk for simple searches

## Next Steps

- Move to [Advanced Practice Exercises](./exercises-advanced.md)
- Learn shell scripting
- Practice with real system logs
