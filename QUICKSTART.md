# Quick Start Guide

Get started with mastering the Linux command line in 5 minutes!

## 1. Clone the Repository

```bash
git clone https://github.com/yourusername/master-linux-command-line.git
cd master-linux-command-line
```

## 2. Choose Your Level

### 🟢 Beginner
Start here if you're new to Linux command line:

```bash
# Read the basics tutorial
cat tutorials/01-Basics.md

# Start with beginner exercises
cat exercises/exercises-beginner.md

# Run the basic commands example
bash examples/basic-commands.sh
```

### 🟡 Intermediate
Already know the basics? Learn advanced techniques:

```bash
# Read intermediate tutorial
cat tutorials/02-Intermediate.md

# Try intermediate exercises
cat exercises/exercises-intermediate.md

# Run text processing examples
bash examples/text-processing.sh
```

### 🔴 Advanced
Master system administration:

```bash
# Read advanced tutorial
cat tutorials/03-Advanced.md

# Try advanced exercises (coming soon)

# Run system info examples
bash examples/system-info.sh
```

## 3. Quick Command Reference

Need a quick reference? Check the cheat sheet:

```bash
cat CHEATSHEET.md
```

## 4. Key Resources

| Resource | Purpose | Location |
|----------|---------|----------|
| README | Project overview | `README.md` |
| Tutorials | Learn by topic | `tutorials/` |
| Exercises | Practice exercises | `exercises/` |
| Examples | Working scripts | `examples/` |
| Cheat Sheet | Quick reference | `CHEATSHEET.md` |
| Contributing | How to contribute | `CONTRIBUTING.md` |

## 5. First Exercises (5 minutes)

Try these basic commands in your terminal:

```bash
# See current directory
pwd

# List files
ls -la

# Create a directory
mkdir my-test-dir

# Navigate into it
cd my-test-dir

# Create a file
touch myfile.txt

# View files
ls

# Go back
cd ..

# List all
ls -la
```

## 6. Run Example Scripts

### Basic Commands Example
```bash
bash examples/basic-commands.sh
```

**What it does:**
- Creates and manipulates test files
- Demonstrates navigation
- Shows file operations

### Text Processing Example
```bash
bash examples/text-processing.sh
```

**What it does:**
- Shows grep usage
- Demonstrates sed functionality
- Shows awk power
- Examples of piping

### System Info Example
```bash
bash examples/system-info.sh
```

**What it does:**
- Displays system information
- Shows disk usage
- Shows memory usage
- Shows running processes

## 7. Next Steps

After completing the quick start:

1. **Pick a level** - Choose beginner, intermediate, or advanced
2. **Read the tutorial** - Understand concepts and examples
3. **Do the exercises** - Practice with hands-on tasks
4. **Reference the cheat sheet** - Look up commands as needed
5. **Experiment** - Try variations and combinations

## 8. Tips for Success

✅ **Do's:**
- Type commands instead of copy-pasting
- Experiment in a test directory
- Read error messages carefully
- Use `man command` for help
- Practice regularly

❌ **Don'ts:**
- Don't use `rm -rf /` 😱
- Don't run unknown scripts with `sudo`
- Don't delete system directories
- Don't practice on production systems
- Don't skip the basics

## 9. Common Questions

### I'm stuck on a command
```bash
# Get help with any command
man command_name
command_name --help
```

### I want to go back to a previous directory
```bash
cd -              # Go to last directory
cd ~              # Go to home
cd ../            # Go up one level
```

### I accidentally created something, how do I remove it?
```bash
rm file.txt       # Remove file
rmdir directory   # Remove empty directory
rm -r directory   # Remove directory with contents
```

### How do I create a file with content?
```bash
# Method 1: Using echo
echo "content" > filename.txt

# Method 2: Using cat with heredoc
cat > filename.txt << EOF
line 1
line 2
line 3
EOF

# Method 3: Using a text editor
nano filename.txt
```

## 10. Useful Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl+C` | Cancel current command |
| `Ctrl+A` | Go to beginning of line |
| `Ctrl+E` | Go to end of line |
| `Ctrl+R` | Search command history |
| `Tab` | Auto-complete |
| `↑ ↓` | Command history |

## 11. Resources

- **Man Pages**: `man command`
- **Cheat Sheet**: See `CHEATSHEET.md`
- **GNU Documentation**: https://www.gnu.org/
- **Linux Manual**: https://man7.org/

## 12. Contributing

Found an error or have a suggestion?

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to contribute!

---

**Ready to start?**

```bash
# Start with basics
cat tutorials/01-Basics.md
```

or

```bash
# Run an example
bash examples/basic-commands.sh
```

Happy learning! 🐧
