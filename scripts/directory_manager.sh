#!/bin/bash


if [ -d "OS_Project_Automated" ]; then
    echo "Project directory already exists"
else
    mkdir -p OS_Project_Automated
fi


mkdir -p OS_Project_Automated/subdirectory{1..3}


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



echo "First test file" > OS_Project_Automated/subdirectory1/file1.txt

cp OS_Project_Automated/subdirectory1/file1.txt OS_Project_Automated/subdirectory2/

mv -f OS_Project_Automated/subdirectory2/file2.txt OS_Project_Automated/subdirectory3/moved_file.txt

rm -f OS_Project_Automated/subdirectory2/file1.txt

echo "Final directory structure:"
ls -R OS_Project_Automated

echo "Using absolute path:"
cat "$PWD/OS_Project_Automated/subdirectory1/file1.txt"

echo "Using relative path:"
cat OS_Project_Automated/subdirectory1/file1.txt

