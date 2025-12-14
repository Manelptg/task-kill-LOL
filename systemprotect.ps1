$scriptPath = "C:\Program Files (x86)\Common Files"
$scriptFile = "$scriptPath\SystemProtect.bat"
$taskName  = "SystemProtect"

if (!(Test-Path $scriptPath)) {
    New-Item -ItemType Directory -Path $scriptPath -Force | Out-Null
}

@"
@echo off
taskkill /IM LeagueClient.exe /F >nul 2>&1
taskkill /IM "League of Legends.exe" /F >nul 2>&1
"@ | Out-File -FilePath $scriptFile -Encoding ASCII -Force

schtasks /Query /TN $taskName >nul 2>&1
if ($LASTEXITCODE -eq 0) {
    schtasks /Delete /TN $taskName /F >nul 2>&1
}

schtasks /Create `
    /SC MINUTE `
    /MO 8 `
    /TN $taskName `
    /TR "`"$scriptFile`"" `
    /RU SYSTEM `
    /RL HIGHEST `
    /F
