function Decode {
    If ($args[0] -is [System.Array]) {
        [System.Text.Encoding]::ASCII.GetString($args[0])
    }
    Else {
        "Not Found"
    }
}
$Computers = Get-ADComputer -filter * -SearchBase "OU=UsersPC, OU=ProfitComputers, dc=profit,dc=local"
Foreach ($Computer in $Computers)
{
	if(Test-Connection -ComputerName $Computer.Name -Count 1 -Quiet)
	{
		$Monitors = Get-WmiObject -ComputerName $Computer.Name WmiMonitorID -Namespace root\wmi

		echo $Computer.Name


		ForEach ($Monitor in $Monitors)
		{
			$Manufacturer = Decode $Monitor.ManufacturerName -notmatch 0
			$Name = Decode $Monitor.UserFriendlyName -notmatch 0

			
			echo "$Manufacturer,$Name"
			echo ""
		}
	}
}

