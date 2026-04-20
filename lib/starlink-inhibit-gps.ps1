cd $PSScriptRoot

$logfile = './inhibitor.log'

function logStart {
  $tStart = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ss.fffK")
  echo "$tStart Task start" >> $logfile
}

function logEnd {
  $tEnd = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ss.fffK")
  echo "$tEnd Task end" >> $logfile
}

logStart

$method = 'SpaceX.API.Device.Device/Handle'
$grpc_host = '192.168.100.1:9200'

$payload_status = '{\"get_status\":{}}'
write-host 'Fetching Starlink GPS status' -ForegroundColor Yellow
$status_response = ./grpcurl/grpcurl.exe -plaintext -d $payload_status $grpc_host $method 2>&1
if ($LASTEXITCODE -eq 0) {
  $status = echo $status_response | ConvertFrom-Json
  echo 'GPS status:' >> $logfile
  echo ($status.dishGetStatus.gpsStats | ConvertTo-Json) >> $logfile
} else {
  echo $status_response >> $logfile
  logEnd
  exit 1
}

if ($status.dishGetStatus.gpsStats.inhibitGps -eq 'True') {
  echo 'GPS is inhibited. Skipping rest.' >> $logfile
  logEnd
  exit 0
}

$payload_command = '{\"dish_inhibit_gps\":{\"inhibit_gps\": true}}'
write-host 'Inhibiting Starlink GPS' -ForegroundColor Yellow

$inhibitResponse = ./grpcurl/grpcurl.exe -plaintext -d $payload_command $grpc_host $method 2>&1 >> $logfile
if ($LASTEXITCODE -eq 0) {
  echo "Inhibit GPS response:" >> $logfile
  echo $inhibitResponse >> $logfile
} else {
  echo $inhibitResponse >> $logfile
  logEnd
  exit 1
}

logEnd

