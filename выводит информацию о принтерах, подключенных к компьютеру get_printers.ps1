$Directory = "\\share.pr-lg.ru\share\Departments\����� �������������� ����������\Private\vnc\*.*"
$Computers = Get-ADComputer -filter * -SearchBase "OU=UsersPC, OU=ProfitComputers, dc=profit,dc=local"
Foreach ($Computer in $Computers)
{
	if(Test-Connection -ComputerName $Computer.Name -Count 1 -Quiet)
	{
        $ComputerName = $Computer.Name
		$Printers = Get-WmiObject -Class Win32_Printer -ComputerName "security-nlk" | ft Name,ShareName,PortName,DriverName,Location -Autosize
		
        echo $ComputerName
        echo "____________"
        Foreach($Printer in $Printers) {
            echo $Printer
        }
	}
}
