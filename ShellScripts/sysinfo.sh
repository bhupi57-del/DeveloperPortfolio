#!/usr/bin/env bash
# Author: Bhupender Saini (Roll No: 2601730157)
# Description: System Information Report script for DeveloperPortfolio assignment

echo "============================================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: Bhupender Saini | Roll Number: 2601730157"
echo "Date: $(date)"
echo "============================================================"

echo ""
echo "--- CPU Information ---"
if command -v lscpu >/dev/null 2>&1; then
    lscpu | grep -E "Model name|CPU\(s\):" | head -2
else
    CPU_MODEL=$(powershell.exe -NoProfile -Command "(Get-CimInstance Win32_Processor).Name" | tr -d '\r')
    CPU_CORES=$(powershell.exe -NoProfile -Command "(Get-CimInstance Win32_Processor).NumberOfCores" | tr -d '\r')
    echo "CPU Model : $CPU_MODEL"
    echo "CPU Cores : $CPU_CORES"
fi

echo ""
echo "--- Memory Usage ---"
if command -v free >/dev/null 2>&1; then
    free -h | awk 'NR==2 {print "Total Memory: " $2 "\nUsed Memory : " $3}'
else
    MEM_RAW=$(powershell.exe -NoProfile -Command "\$os=Get-CimInstance Win32_OperatingSystem; \$t=[math]::Round(\$os.TotalVisibleMemorySize/1MB,2); \$u=[math]::Round((\$os.TotalVisibleMemorySize-\$os.FreePhysicalMemory)/1MB,2); Write-Output \"\$t \$u\"" | tr -d '\r')
    echo "$MEM_RAW" | awk '{print "Total Memory: " $1 " GB\nUsed Memory : " $2 " GB"}'
fi

echo ""
echo "--- Top 3 Processes by CPU Usage ---"
if ps aux --sort=-%cpu >/dev/null 2>&1; then
    ps aux --sort=-%cpu | head -n 4
else
    powershell.exe -NoProfile -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 Name, Id, @{Name='CPU_Sec';Expression={[math]::Round(\$_.CPU,2)}} | Format-Table -AutoSize" | tr -d '\r' | sed '/^$/d' | head -n 5
fi

echo ""
echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
