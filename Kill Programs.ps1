
#Get-WmiObject Win32_Product | ft name,version,vendor,packagename
#(Get-WmiObject Win32_Product -Filter "Name = 'Агент администрирования Kaspersky Security Center'").Uninstall()



#Get-ChildItem


$computerName = "test-pc"
$programName = "Агент администрирования Kaspersky Security Center"

Invoke-Command -ComputerName $computerName -ScriptBlock {
    param($programName)
    $app = Get-WmiObject -Class Win32_Product | Where-Object {$_.Name -like $programName}
    if ($app) {
        $app.Uninstall()
        Write-Output "Программа $programName успешно удалена."
    } else {
        Write-Output "Программа $programName не найдена на компьютере."
    }
} -ArgumentList $programName

