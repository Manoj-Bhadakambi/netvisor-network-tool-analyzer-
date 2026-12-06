# NetVisor Agent Service Installation & Configuration Script
# Requires Administrator privileges

$ErrorActionPreference = "Stop"

$ProjectRoot = (Get-Item "$PSScriptRoot\..").FullName
$VenvPython = Join-Path $ProjectRoot ".venv\Scripts\python.exe"
if (-not (Test-Path $VenvPython)) {
    $VenvPython = (Get-Command python.exe -ErrorAction SilentlyContinue).Source
}

Write-Host "[*] Project Root: $ProjectRoot" -ForegroundColor Cyan
Write-Host "[*] Using Python: $VenvPython" -ForegroundColor Cyan

# 1. Stop existing service if running
Write-Host "[*] Checking existing NetVisorAgent service..." -ForegroundColor Yellow
$ExistingService = Get-Service -Name "NetVisorAgent" -ErrorAction SilentlyContinue
if ($ExistingService) {
    if ($ExistingService.Status -eq "Running") {
        Write-Host "[*] Stopping existing NetVisorAgent service..." -ForegroundColor Yellow
        Stop-Service -Name "NetVisorAgent" -Force
    }
    Write-Host "[*] Removing existing NetVisorAgent service registration..." -ForegroundColor Yellow
    & $VenvPython "$ProjectRoot\netvisor_service.py" remove
}

# 2. Install service
Write-Host "[*] Registering NetVisorAgent service..." -ForegroundColor Green
& $VenvPython "$ProjectRoot\netvisor_service.py" --startup manual install

# 3. Configure service recovery & startup behavior
& sc.exe failure NetVisorAgent reset= 86400 actions= restart/60000/restart/60000/restart/60000 | Out-Null
& sc.exe config NetVisorAgent start= demand | Out-Null

# 4. Configure registry environment variables
$RegKeyPath = "HKLM:\System\CurrentControlSet\Services\NetVisorAgent"
if (Test-Path $RegKeyPath) {
    $PythonDir = Split-Path $VenvPython -Parent
    $VenvRoot = Split-Path $PythonDir -Parent
    $SitePackages = Join-Path $VenvRoot "Lib\site-packages"
    if (-not (Test-Path $SitePackages)) {
        $SitePackages = Join-Path $PythonDir "Lib\site-packages"
    }

    $PythonBaseHome = $PythonDir
    $PyvenvCfg = Join-Path $ProjectRoot ".venv\pyvenv.cfg"
    if (Test-Path $PyvenvCfg) {
        Get-Content $PyvenvCfg | ForEach-Object {
            if ($_ -match "home\s*=\s*(.*)") {
                $PythonBaseHome = $matches[1].Trim()
            }
        }
    }
    Get-ChildItem -Path $PythonBaseHome -Filter "python3*.dll" -ErrorAction SilentlyContinue | ForEach-Object {
        Copy-Item $_.FullName -Destination $VenvRoot -Force -ErrorAction SilentlyContinue
    }

    $Win32Dir = Join-Path $SitePackages "win32"
    $Win32Lib = Join-Path $Win32Dir "lib"
    $Win32Com = Join-Path $SitePackages "win32com"
    $PywinSys32 = Join-Path $SitePackages "pywin32_system32"

    $EnvValues = @(
        "PYTHONPATH=$SitePackages;$Win32Dir;$Win32Lib;$Win32Com;$ProjectRoot",
        "SystemRoot=C:\Windows",
        "PATH=$VenvRoot;$PythonDir;$PythonBaseHome;$PywinSys32;$Win32Dir;C:\Windows\system32;C:\Windows;C:\Windows\System32\WindowsPowerShell\v1.0",
        "NETVISOR_DPI_TRUST_SCOPE=LocalMachine",
        "NETVISOR_DPI_CAPTURE_MODE=local_browsers"
    )

    Set-ItemProperty -Path $RegKeyPath -Name "Environment" -Value $EnvValues -Type MultiString
    
    $PythonClassKeyPath = "HKLM:\System\CurrentControlSet\Services\NetVisorAgent\PythonClass"
    if (-not (Test-Path $PythonClassKeyPath)) {
        New-Item -Path $PythonClassKeyPath -Force | Out-Null
    }
    Set-ItemProperty -Path $PythonClassKeyPath -Name "(default)" -Value "netvisor_service.NetVisorAgentService"

    $PythonPathKeyPath = "HKLM:\System\CurrentControlSet\Services\NetVisorAgent\PythonPath"
    if (-not (Test-Path $PythonPathKeyPath)) {
        New-Item -Path $PythonPathKeyPath -Force | Out-Null
    }
    $PyPathVal = "$ProjectRoot;$SitePackages;$Win32Dir;$Win32Lib;$Win32Com"
    Set-ItemProperty -Path $PythonPathKeyPath -Name "(default)" -Value $PyPathVal
    Write-Host "[+] Registry environment, PythonClass, and PythonPath configured successfully." -ForegroundColor Green
} else {
    Write-Host "[-] Warning: Service registry key not found at $RegKeyPath" -ForegroundColor Red
}

Write-Host "`n[+] NetVisorAgent service installation complete!" -ForegroundColor Green
Write-Host "[*] You can start the service anytime using 'NetVisor Manager.exe' or 'Start-Service NetVisorAgent'." -ForegroundColor Cyan
