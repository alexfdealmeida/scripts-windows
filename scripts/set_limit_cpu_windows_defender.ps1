Write-Host "Limitando utilizacao do processador em 30%..."`r`n
Set-MpPreference -ScanAvgCPULoadFactor 30 -EnableLowCpuPriority $true
Get-MpPreference | Select-Object ScanAvgCPULoadFactor,EnableLowCpuPriority,ScanOnlyIfIdleEnabled,ScanScheduleDay,ScanScheduleTime,ExclusionPath,ExclusionProcess

Read-Host "Pressione qualquer tecla para finalizar..."