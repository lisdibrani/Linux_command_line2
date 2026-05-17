#!/bin/bash

# Basic Linux Commands Examples
# This script demonstrates common Linux commands

echo "=== Basic Linux Commands ==="
echo

# 1. File Navigation
echo "1. Current Directory:"
pwd
echo

# 2. List Files
echo "2. List Files (simple):"
ls
echo

# 3. Create Files and Directories
echo "3. Creating test directory..."
mkdir -p test_dir/subdir
touch test_dir/file1.txt
touch test_dir/file2.txt
echo "Created test_dir with files"
echo

# 4. Directory Listing with Details
echo "4. Directory Contents (detailed):"
ls -la test_dir/
echo

# 5. File Operations
echo "5. Copying files..."
cp test_dir/file1.txt test_dir/file1_copy.txt
echo "File copied"
echo

# 6. Renaming Files
echo "6. Renaming files..."
mv test_dir/file1_copy.txt test_dir/file1_backup.txt
echo "File renamed"
echo

# 7. Display File Contents
echo "7. Adding content to file:"
echo "Hello, Linux!" > test_dir/file1.txt
cat test_dir/file1.txt
echo

# 8. Searching Files
echo "8. Searching for pattern:"
echo -e "apple\nbanana\napricot" > test_dir/fruits.txt
grep "ap" test_dir/fruits.txt
echo

# 9. Counting Lines
echo "9. Counting lines in file:"
wc -l test_dir/fruits.txt
echo

# 10. Cleanup
echo "10. Cleaning up test directory..."
rm -rf test_dir/
echo "Test directory removed"
echo

echo "=== Examples Complete ==="
