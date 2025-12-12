##find name of WiFi adapter and store it in a variable
$adapterName = Get-NetAdapter | Where-Object {$_.InterfaceDescription -match 'Wireless|WiFi'} | Select-Object -ExpandProperty Name

##call function to enable ethernet adapter using variable created above
Enable-NetAdapter -Name $adapterName -Confirm:$False

