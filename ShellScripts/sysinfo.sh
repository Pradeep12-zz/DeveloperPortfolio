#!/usr/bin/env bash
# Author: Pradeep Chaudhary

echo "=========================================="
echo "Name: Pradeep Chaudhary | Roll No: 2601010111 | Date: $(date)"
echo "=========================================="

CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo 2>/dev/null)
CPU_CORES=$(nproc 2>/dev/null || echo "${NUMBER_OF_PROCESSORS:-Unknown}")
if [ -z "$CPU_MODEL" ]; then
  CPU_MODEL=$(powershell.exe -NoProfile -Command "(Get-CimInstance Win32_Processor | Select-Object -First 1 -ExpandProperty Name)" 2>/dev/null | tr -d '\r')
fi
echo "CPU Model: ${CPU_MODEL:-Unknown} | Cores: ${CPU_CORES:-Unknown}"

if command -v free >/dev/null 2>&1; then
  free -h | awk '/^Mem:/ {print "Memory Total: " $2 " | Memory Used: " $3}'
else
  powershell.exe -NoProfile -Command "\$os = Get-CimInstance Win32_OperatingSystem; \$tot = [math]::Round(\$os.TotalVisibleMemorySize/1MB,2); \$used = [math]::Round((\$os.TotalVisibleMemorySize - \$os.FreePhysicalMemory)/1MB,2); Write-Output \"Memory Total: \${tot} GB | Memory Used: \${used} GB\"" | tr -d '\r'
fi

echo "Top 3 Processes by CPU Usage:"
if ps -eo pid,comm,%cpu --sort=-%cpu >/dev/null 2>&1; then
  ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
else
  ps aux | sort -k5 -nr | head -n 3
fi

echo "=========================================="
echo "Report generated successfully."
