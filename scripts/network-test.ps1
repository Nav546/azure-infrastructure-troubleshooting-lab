param(
    [Parameter(Mandatory = $true)]
    [string]$Server,

    [int]$Port = 80
)

Write-Host "=== Network Connectivity Check ==="

$Result = Test-NetConnection -ComputerName $Server -Port $Port

if ($Result.TcpTestSucceeded) {
    Write-Host "SUCCESS: TCP port $Port is accessible." -ForegroundColor Green
}
else {
    Write-Host "FAILED: TCP port $Port is inaccessible." -ForegroundColor Red
    return
}

Write-Host "=== HTTP Response Check ==="

curl.exe -I --max-time 10 "http://${Server}:$Port"
