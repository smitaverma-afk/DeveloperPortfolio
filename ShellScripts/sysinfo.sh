#!/bin/bash
# Author: Smita (2601010299)

echo "=========================================="
echo "Name: Smita | Roll No: 2601010299 | Date: $(date)"
echo "=========================================="
echo "CPU Info:"
wmic cpu get Name,NumberOfCores 2>/dev/null || lscpu | grep -E "Model name|CPU\(s\):"
echo ""
echo "Memory Usage:"
wmic OS get FreePhysicalMemory,TotalVisibleMemorySize 2>/dev/null || free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}'
echo ""
echo "Top 3 Processes:"
ps aux | head -n 4
echo "=========================================="
echo "Report generated successfully."
