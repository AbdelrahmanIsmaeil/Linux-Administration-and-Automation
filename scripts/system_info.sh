#!/bin/bash

echo "========== SYSTEM INFORMATION REPORT =========="

echo ""
echo "Current User:"
whoami

echo ""
echo "Current Date and Time:"
date

echo ""
echo "Hostname:"
hostname

echo ""
echo "Current Directory:"
pwd

echo ""
echo "Disk Usage:"
df -h

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Running Processes:"
ps

echo ""
echo "========== END OF REPORT =========="
