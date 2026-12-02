
#!/bin/bash
# Author: Student
# Purpose: Generate a system information report

STUDENT_NAME="Sonakshi Gupta"
ROLL_NUMBER="2601730234"

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"
echo "Name: $STUDENT_NAME"
echo "Roll Number: $ROLL_NUMBER"
echo "Date: $(date)"
echo ""

echo "----------- CPU INFORMATION ----------"

if [ "$(uname)" = "Linux" ]; then
    lscpu | grep -E 'Model name|CPU\(s\)' | head -2
    echo ""
    echo "----------- MEMORY INFORMATION -------"
    free -h | awk 'NR==2 {
        print "Total Memory: " $2
        print "Used Memory: " $3
    }'
    echo ""
    echo "----------- TOP 3 PROCESSES ----------"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -4

elif [ "$(uname)" = "Darwin" ]; then
    echo "CPU Model: $(sysctl -n machdep.cpu.brand_string 2>/dev/null || sysctl -n hw.model)"
    echo "CPU Cores: $(sysctl -n hw.ncpu)"
    echo ""
    echo "----------- MEMORY INFORMATION -------"
    echo "Physical Memory: $(sysctl -n hw.memsize) bytes"
    echo "Memory statistics:"
    vm_stat | head -6
    echo ""
    echo "----------- TOP 3 PROCESSES ----------"
    ps -Ao pid,comm,%cpu | sort -k3 -nr | head -4
fi

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"

