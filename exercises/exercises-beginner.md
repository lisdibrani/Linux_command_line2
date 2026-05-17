# Beginner Practice Exercises

## Exercise Set 1: Navigation and Basic Commands

### Exercise 1.1: Directory Navigation
Navigate through your filesystem:
```bash
# 1. Print current working directory
pwd

# 2. Navigate to home directory
cd ~

# 3. Create a directory called "linux-practice"
mkdir linux-practice

# 4. Change into that directory
cd linux-practice

# 5. Verify you're in the correct directory
pwd
```

**Expected output:** Should show the path ending with `/linux-practice`

---

### Exercise 1.2: Creating and Managing Files
```bash
# 1. Create three files
touch file1.txt file2.txt file3.txt

# 2. List files to verify
ls

# 3. Rename file1.txt to documents.txt
mv file1.txt documents.txt

# 4. Copy file2.txt to file2_backup.txt
cp file2.txt file2_backup.txt

# 5. List files again
ls -l
```

**Expected output:** Should show 5 files

---

### Exercise 1.3: Directory Creation and Navigation
```bash
# 1. Create nested directories
mkdir -p backup/documents/important

# 2. List directory structure
ls -R

# 3. Navigate to nested directory
cd backup/documents/important

# 4. Create a file here
touch secret.txt

# 5. Go back to parent directory (2 levels)
cd ../../

# 6. Verify location
pwd
```

---

## Exercise Set 2: File Viewing and Content

### Exercise 2.1: Creating and Viewing Files
```bash
# 1. Create a file with content
cat > myfile.txt << EOF
Line 1: Hello
Line 2: World
Line 3: Linux
Line 4: Command
Line 5: Line
EOF

# 2. View the entire file
cat myfile.txt

# 3. View first 2 lines
head -2 myfile.txt

# 4. View last 2 lines
tail -2 myfile.txt

# 5. View file with line numbers
cat -n myfile.txt
```

---

### Exercise 2.2: Searching in Files
```bash
# 1. Create a file with multiple entries
cat > animals.txt << EOF
cat
dog
elephant
cat
bird
cat
fish
EOF

# 2. Count occurrences of "cat"
grep -c "cat" animals.txt

# 3. Show lines with "cat" and line numbers
grep -n "cat" animals.txt

# 4. Count total lines
wc -l animals.txt

# 5. Display unique entries
sort animals.txt | uniq
```

---

## Exercise Set 3: File Permissions

### Exercise 3.1: Understanding Permissions
```bash
# 1. Create a test file
touch testfile.txt

# 2. View current permissions
ls -l testfile.txt

# 3. Make file executable
chmod +x testfile.txt

# 4. Remove write permission
chmod -w testfile.txt

# 5. Verify changes
ls -l testfile.txt

# 6. Add write permission back
chmod +w testfile.txt
```

---

### Exercise 3.2: Numeric Permission Changes
```bash
# 1. Create test file
touch perm_test.txt

# 2. Set to read/write for owner, read for others (644)
chmod 644 perm_test.txt
ls -l perm_test.txt

# 3. Set to read/write/execute for owner only (700)
chmod 700 perm_test.txt
ls -l perm_test.txt

# 4. Set to read/write/execute for everyone (777)
chmod 777 perm_test.txt
ls -l perm_test.txt
```

---

## Challenge Exercises

### Challenge 1: File Organization
Create a directory structure and organize files:

```bash
# 1. Create directory structure
mkdir -p ~/project/{src,docs,tests,build}

# 2. Create files in appropriate directories
touch ~/project/src/main.py
touch ~/project/docs/README.md
touch ~/project/tests/test.py

# 3. List entire structure
find ~/project -type f

# 4. Count files in each directory
echo "Source files: $(ls ~/project/src | wc -l)"
echo "Doc files: $(ls ~/project/docs | wc -l)"
```

---

### Challenge 2: Backup Creation
```bash
# 1. Create source directory with files
mkdir source
touch source/file1.txt source/file2.txt

# 2. Create backup directory
mkdir backup

# 3. Copy all files to backup
cp -r source/* backup/

# 4. Verify backup
ls -la backup/

# 5. Create timestamp backup
tar -czf backup_$(date +%Y%m%d).tar.gz source/

# 6. List backups
ls -lh backup*.tar.gz
```

---

## Answers and Solutions

### Exercise 1.1 Solution
```bash
pwd
cd ~
mkdir linux-practice
cd linux-practice
pwd  # Shows /home/username/linux-practice
```

### Exercise 1.2 Solution
```bash
touch file1.txt file2.txt file3.txt
ls
mv file1.txt documents.txt
cp file2.txt file2_backup.txt
ls -l
```

### Challenge 1 Solution
```bash
mkdir -p ~/project/{src,docs,tests,build}
touch ~/project/src/main.py
touch ~/project/docs/README.md
touch ~/project/tests/test.py
find ~/project -type f
```

---

## Tips for Success

1. **Practice regularly** - Run these exercises multiple times
2. **Type commands** - Don't copy/paste; typing helps muscle memory
3. **Experiment** - Try variations of commands
4. **Read error messages** - They often tell you what went wrong
5. **Use man pages** - `man command` shows documentation
6. **Cleanup** - Remove test files and directories when done

## Next Steps

After completing these exercises:
- Move to [Intermediate Practice Exercises](./exercises-intermediate.md)
- Explore shell scripting
- Learn about file permissions in depth
