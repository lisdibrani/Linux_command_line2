# Basics: Essential Linux Commands

## Module 1: Navigation and File Operations

### Understanding the Linux Filesystem

The Linux filesystem follows a hierarchical structure:
- `/` - Root directory
- `/home` - User home directories
- `/bin` - Essential binaries
- `/etc` - Configuration files
- `/var` - Variable data
- `/tmp` - Temporary files

### Essential Commands

#### 1. **pwd** - Print Working Directory
Shows your current location in the filesystem.

```bash
pwd
# Output: /home/username/documents
```

#### 2. **ls** - List Files
List files and directories in the current directory.

```bash
ls                    # Simple listing
ls -l                 # Long format with details
ls -la                # Include hidden files
ls -lh                # Human-readable file sizes
ls -R                 # Recursive listing
```

#### 3. **cd** - Change Directory
Navigate between directories.

```bash
cd /home              # Go to absolute path
cd ..                 # Go up one level
cd ~                  # Go to home directory
cd -                  # Go to previous directory
cd /home/user/docs    # Navigate with full path
```

#### 4. **mkdir** - Make Directory
Create new directories.

```bash
mkdir myFolder                    # Create single directory
mkdir -p path/to/nested/folder   # Create nested directories
mkdir folder1 folder2 folder3    # Create multiple directories
```

#### 5. **cp** - Copy Files
Copy files or directories.

```bash
cp file.txt file_copy.txt        # Copy file
cp -r directory/ backup/         # Copy directory recursively
cp *.txt backup/                 # Copy all .txt files
```

#### 6. **mv** - Move/Rename Files
Move or rename files and directories.

```bash
mv oldname.txt newname.txt       # Rename file
mv file.txt /home/user/docs/     # Move file to directory
mv folder/ /new/location/        # Move directory
```

#### 7. **rm** - Remove Files
Delete files and directories.

```bash
rm file.txt                      # Delete file
rm -f file.txt                   # Force delete (no confirmation)
rm -r directory/                 # Delete directory and contents
rm *.txt                         # Delete all .txt files
```

#### 8. **touch** - Create Empty File
Create an empty file or update timestamp.

```bash
touch newfile.txt
touch file1.txt file2.txt file3.txt
```

### File Viewing Commands

#### 1. **cat** - Display File Contents
```bash
cat file.txt              # Display entire file
cat file1.txt file2.txt   # Display multiple files
```

#### 2. **less** - View File Page by Page
```bash
less largefile.txt
# Press: q to quit, Space to next page, b for previous page
```

#### 3. **head** - View First Lines
```bash
head file.txt             # First 10 lines
head -n 20 file.txt       # First 20 lines
```

#### 4. **tail** - View Last Lines
```bash
tail file.txt             # Last 10 lines
tail -n 20 file.txt       # Last 20 lines
tail -f log.txt           # Follow file (live updates)
```

### Practice Exercises

#### Exercise 1: Navigation
1. Open terminal and find your current directory using `pwd`
2. Navigate to your home directory
3. Create a folder named "linux-practice"
4. Navigate into it

#### Exercise 2: File Operations
1. Create a file named "notes.txt" with `touch`
2. Create three subdirectories: docs, scripts, data
3. Copy notes.txt to each subdirectory
4. Rename one copy to "backup.txt"

#### Exercise 3: Viewing Files
1. Create a file with 50 lines of text
2. View first 10 lines with head
3. View last 5 lines with tail
4. View entire file with cat

### Solution: Exercise 1
```bash
pwd
cd ~
mkdir linux-practice
cd linux-practice
```

### Solution: Exercise 2
```bash
touch notes.txt
mkdir docs scripts data
cp notes.txt docs/
cp notes.txt scripts/
cp notes.txt data/
mv data/notes.txt data/backup.txt
```

### Solution: Exercise 3
```bash
# Create file with content
for i in {1..50}; do echo "Line $i" >> myfile.txt; done

head -10 myfile.txt
tail -5 myfile.txt
cat myfile.txt
```

## Next Steps
- Continue to [Module 2: Permissions and Ownership](./02-Permissions.md)
- Practice these commands regularly
- Experiment safely in your practice directory
