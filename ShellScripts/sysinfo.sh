
#!/bin/bash

# System Information Report

echo "================================"
echo "     SYSTEM INFORMATION"
echo "================================"

echo ""
echo "Student Name: Sanskriti Verma"
echo "Date: $(date)"

echo ""
echo "----- CPU INFORMATION -----"
lscpu | grep "Model name"

echo ""
echo "----- MEMORY INFORMATION -----"
free -h

echo ""
echo "----- TOP 3 PROCESSES -----"
ps aux --sort=-%cpu | head -4

echo ""
echo "System report generated successfully!"
