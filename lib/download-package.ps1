$URL="https://github.com/fullstorydev/grpcurl/releases/download/v1.9.3/grpcurl_1.9.3_windows_x86_64.zip"
$zip= "$PSScriptRoot\grpcurl.zip"
$target= "$PSScriptRoot\grpcurl"

write-host "Downloading package: $URL" -ForegroundColor Yellow
Invoke-WebRequest -UseBasicParsing $URL -OutFile $zip -ErrorAction Stop

write-host "Unzipping to: $zip" -ForegroundColor Yellow
Expand-Archive -LiteralPath $zip -Force -DestinationPath $target

Remove-Item -Path $zip -Force
