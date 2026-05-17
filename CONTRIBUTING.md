# Contributing to Master the Linux Command Line

Thank you for your interest in contributing! This document provides guidelines for contributing to the project.

## Code of Conduct

- Be respectful and inclusive
- Welcome diverse perspectives
- Provide constructive feedback
- Help others learn and grow

## How to Contribute

### 1. Reporting Issues

Found a bug or have a suggestion?
- Check existing issues first
- Create a clear issue title
- Provide detailed description
- Include steps to reproduce (if applicable)
- Add example code or logs

### 2. Submitting Changes

#### Fork and Clone
```bash
# Fork the repository on GitHub
# Clone your fork
git clone https://github.com/yourusername/master-linux-command-line.git
cd master-linux-command-line
```

#### Create a Branch
```bash
# Create a feature branch
git checkout -b feature/add-new-topic
# or for fixes
git checkout -b fix/correct-typo
```

#### Make Your Changes
- Follow the existing code style
- Keep commits small and focused
- Write clear commit messages
- Test your changes

#### Commit and Push
```bash
git add .
git commit -m "Add new tutorial on advanced piping"
git push origin feature/add-new-topic
```

#### Open a Pull Request
- Compare to main branch
- Write a clear PR description
- Reference related issues
- Wait for review

## Types of Contributions

### Documentation Improvements
- Fix typos and grammar
- Clarify explanations
- Add examples
- Improve formatting

### New Content
- New tutorial modules
- Additional exercises
- Practical scripts
- Real-world examples

### Code Examples
- Add working script examples
- Improve existing scripts
- Add error handling
- Add comments

### Testing
- Test exercises and examples
- Report issues on different systems
- Verify solutions

## Style Guidelines

### Markdown Files
- Use clear headings (H1, H2, H3)
- Add code blocks with language highlighting
- Use descriptive link text
- Keep paragraphs short
- Include examples

### Bash Scripts
```bash
#!/bin/bash

# Add header comment describing script

# Use meaningful variable names
# Add comments for complex sections
# Include error handling
# Make scripts portable

# Example
my_variable="value"
if [ -z "$my_variable" ]; then
    echo "Error: variable is empty"
    exit 1
fi
```

### File Organization
```
project/
├── README.md
├── tutorials/
│   ├── 01-Basics.md
│   ├── 02-Intermediate.md
│   └── 03-Advanced.md
├── examples/
│   ├── basic-commands.sh
│   ├── text-processing.sh
│   └── system-info.sh
├── exercises/
│   ├── exercises-beginner.md
│   ├── exercises-intermediate.md
│   └── exercises-advanced.md
├── CHEATSHEET.md
├── LICENSE
└── CONTRIBUTING.md
```

## Before Submitting

- [ ] Read the README.md
- [ ] Follow the style guidelines
- [ ] Test your examples/exercises
- [ ] Check for typos and grammar
- [ ] Update related documentation
- [ ] Keep commits clean
- [ ] Reference relevant issues

## Review Process

1. **Submission**: Create a pull request
2. **Review**: Maintainers review your contribution
3. **Feedback**: Address any requested changes
4. **Approval**: Once approved, it will be merged
5. **Release**: Changes included in next release

## Questions?

- Check existing documentation
- Search closed issues
- Open a discussion issue
- Comment on relevant pull requests

## Recognition

Contributors will be recognized in:
- Contributors section of README
- Release notes
- GitHub contributors page

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

Thank you for helping improve this project! 🎉
