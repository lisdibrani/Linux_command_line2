#!/bin/bash

# Text Processing Examples
# Demonstrates grep, sed, awk, and other text processing commands

echo "=== Text Processing Examples ==="
echo

# Create sample data file
cat > sample_data.txt << 'EOF'
user1 john doe 28
user2 jane smith 34
user3 bob johnson 45
user4 alice williams 29
user5 charlie brown 52
EOF

echo "Sample Data:"
cat sample_data.txt
echo
echo "---"
echo

# 1. GREP Examples
echo "1. GREP - Search for patterns:"
echo "   Finding entries with age > 40:"
grep -E "user[345]" sample_data.txt
echo

# 2. SED Examples
echo "2. SED - Stream editor:"
echo "   Replacing 'user' with 'account':"
sed 's/user/account/g' sample_data.txt
echo

# 3. AWK Examples
echo "3. AWK - Text processing:"
echo "   Extracting second column (names):"
awk '{print $2}' sample_data.txt
echo

echo "   Extracting third column (last names):"
awk '{print $3}' sample_data.txt
echo

echo "   Extracting fourth column (age):"
awk '{print $4}' sample_data.txt
echo

# 4. Sorting
echo "4. SORT - Sort output:"
echo "   Sorting by age (numeric):"
sort -k 4 -n sample_data.txt
echo

# 5. Unique
echo "5. UNIQ - Remove duplicates:"
echo -e "apple\napple\nbanana\ncherry\napple" | sort | uniq
echo

# 6. Counting
echo "6. WC - Count words/lines:"
echo "   Line count:"
wc -l sample_data.txt
echo

# 7. Piping Example
echo "7. Piping - Combining commands:"
echo "   Users with 'a' in name:"
cat sample_data.txt | grep -i "a" | cut -d' ' -f1,2,3
echo

# Cleanup
rm sample_data.txt
echo "=== Examples Complete ==="
