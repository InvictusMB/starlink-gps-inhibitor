SCHTASKS /Delete /TN 'Inhibit Starlink GPS' /F

Write-Host -NoNewLine 'Press any key to continue...'
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
