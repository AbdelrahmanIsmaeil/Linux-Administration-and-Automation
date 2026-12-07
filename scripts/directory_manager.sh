#!/bin/bash

# 1. Create the main project directory
if [ -d "OS_Project_Automated" ]; then
    echo "Project directory already exists"
else
    mkdir -p OS_Project_Automated
fi


# 2. Create three subdirectories
mkdir -p OS_Project_Automated/subdirectory{1..3}

# 3. Create sample files
if [ -f "OS_Project_Automated/subdirectory1/file1.txt" ]; then
    echo "file1.txt already exists"
else
    touch OS_Project_Automated/subdirectory1/file1.txt
fi

if [ -f "OS_Project_Automated/subdirectory2/file2.txt" ]; then
    echo "file2.txt already exists"
else
    touch OS_Project_Automated/subdirectory2/file2.txt
fi



# 4. Write sample content
echo "First test file" > OS_Project_Automated/subdirectory1/file1.txt

# 5. Copy file
cp OS_Project_Automated/subdirectory1/file1.txt OS_Project_Automated/subdirectory2/

# 6. Move and rename file
mv -f OS_Project_Automated/subdirectory2/file2.txt OS_Project_Automated/subdirectory3/moved_file.txt

# 7. Remove designated test file
rm -f OS_Project_Automated/subdirectory2/file1.txt

# 8. Display directory structure
echo "Final directory structure:"
ls -R OS_Project_Automated

# 9. Demonstrate absolute path
echo "Using absolute path:"
cat "$PWD/OS_Project_Automated/subdirectory1/file1.txt"

# 10. Demonstrate relative path
echo "Using relative path:"
cat OS_Project_Automated/subdirectory1/file1.txt

