#!/bin/bash

echo "Starting Searching and Text Processing"


mkdir -p reports


find . -type f -name "sample.txt" > reports/find_report.txt
find . -type f -name "*.txt" >> reports/find_report.txt


grep -n "Python" subdirectory1/sample.txt > reports/grep_report.txt


head -n 3 subdirectory1/sample.txt > reports/head_report.txt


tail -n 3 subdirectory1/sample.txt > reports/tail_report.txt


sort subdirectory1/sample.txt > reports/sort_report.txt


sort subdirectory1/sample.txt | uniq -c > reports/uniq_report.txt


wc subdirectory1/sample.txt > reports/wc_report.txt


grep -c "Python" subdirectory1/sample.txt > reports/matching_lines_report.txt


find . -type f -name "*.txt" | wc -l > reports/files_count_report.txt

echo "Searching and Text Processing completed"
echo "Reports saved successfully"
