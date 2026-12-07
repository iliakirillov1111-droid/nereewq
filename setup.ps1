$ErrorActionPreference = 'SilentlyContinue'
Write-Host '=== Ustanavlivaem IIS... ===' -ForegroundColor Cyan
Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServerRole -All -NoRestart | Out-Null
Write-Host '=== IIS gotov ===' -ForegroundColor Green

Write-Host '=== Sazhidaem fayly sayta... ===' -ForegroundColor Cyan
New-Item -ItemType Directory -Path 'C:\inetpub\wwwroot' -Force | Out-Null
Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/iliakirillov1111-droid/nereewq/gh-pages/index.html' -OutFile 'C:\inetpub\wwwroot\index.html'
Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/iliakirillov1111-droid/nereewq/gh-pages/logo.png' -OutFile 'C:\inetpub\wwwroot\logo.png'
Write-Host '=== Fayly skachany ===' -ForegroundColor Green

Write-Host '=== Otkryvaem port 80... ===' -ForegroundColor Cyan
New-NetFirewallRule -DisplayName 'HTTP_in' -Direction Inbound -Protocol TCP -LocalPort 80 -Action Allow | Out-Null

Write-Host '=== Perezapusk web-servera... ===' -ForegroundColor Cyan
Start-Service W3SVC
Restart-Service W3SVC -Force

Write-Host ''
Write-Host '========== GOTOVO! ==========' -ForegroundColor Green
Write-Host 'Sayt ustanovlen. Prover: http://127.0.0.1' -ForegroundColor Yellow
Write-Host '=============================' -ForegroundColor Green
