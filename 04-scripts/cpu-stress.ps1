# File: 04-scripts/cpu-stress.ps1
<#
.SYNOPSIS  CPU stress test for NOC incident simulation
.PARAMETER DurationMinutes  How long to run (default: 3)
.EXAMPLE   .\cpu-stress.ps1 -DurationMinutes 5
#>
param([int]$DurationMinutes = 3)
Write-Host "Starting CPU stress for $DurationMinutes minutes..."
$end = (Get-Date).AddMinutes($DurationMinutes)
$job = Start-Job -Name "CpuStress" -ScriptBlock {
    param($endTime)
    while ((Get-Date) -lt $endTime) {
        $x = 1
        for ($i=0;$i -lt 1000000;$i++){$x=$x*2 % 999983}
    }
} -ArgumentList $end
Write-Host "Job ID: $($job.Id). Stop with: Stop-Job -Name CpuStress"
