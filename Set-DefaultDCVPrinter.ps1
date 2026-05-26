$PrinterName = "DCV Printer"
$TimeoutSeconds = 60
$IntervalSeconds = 5
$Elapsed = 0

while ($Elapsed -lt $TimeoutSeconds) {
    $Printer = Get-Printer -Name $PrinterName -ErrorAction SilentlyContinue

    if ($Printer) {
        (New-Object -ComObject WScript.Network).SetDefaultPrinter($PrinterName)
        Write-Output "Default printer set to $PrinterName"
        exit 0
    }

    Start-Sleep -Seconds $IntervalSeconds
    $Elapsed += $IntervalSeconds
}

Write-Output "Printer $PrinterName not found after $TimeoutSeconds seconds"
exit 1
