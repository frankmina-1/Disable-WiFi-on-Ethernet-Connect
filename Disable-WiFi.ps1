#get wifi adapter name and store it in a variable
$adapterName = Get-NetAdapter | Where-Object {$_.InterfaceDescription -match 'Wireless|WiFi'} | Select-Object -ExpandProperty Name

##use variable created above to disable wifi
Disable-NetAdapter -Name $adapterName -Confirm:$False
