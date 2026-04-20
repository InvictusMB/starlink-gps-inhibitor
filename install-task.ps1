param([Int32]$interval = 5)

./lib/download-package.ps1

$location = Resolve-Path './lib/starlink-inhibit-gps.ps1'
echo "Script location: $location"
SCHTASKS /Create /SC MINUTE /MO $interval /TN 'Inhibit Starlink GPS' /TR "$PsHome\powershell.exe $location" /F

Write-Host -NoNewLine 'Press any key to continue...'
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
