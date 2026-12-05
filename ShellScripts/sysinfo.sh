#!/bin/bash

# Author: Sparsh Suri
# Purpose: Generate system information report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Sparsh Suri"
echo "Roll Number: KRMU 2654252"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
echo "--------------------------------------"
lscpu | grep -E 'Model name|^CPU\(s\):'

echo ""
echo "MEMORY INFORMATION"
echo "--------------------------------------"
free -h | awk 'NR==2 {print "Total Memory: "$2"\nUsed Memory: "$3}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
echo "--------------------------------------"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."

