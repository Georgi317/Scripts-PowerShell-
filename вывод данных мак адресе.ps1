$Computers = Get-ADComputer -filter * -SearchBase "OU=UsersPC, OU=ProfitComputers, dc=profit,dc=local"
Foreach ($Computer in $Computers)
{
	$result = ""
	if(Test-Connection -ComputerName $Computer.Name -Count 1 -Quiet)
	{

		$colItems = get-wmiobject -ComputerName $Computer.Name -class "Win32_NetworkAdapterConfiguration"  |Where{$_.IpEnabled -Match "True"}

			foreach ($objItem in $colItems) {

				$result = $result + $objItem.Description + " - " + $objItem.MACAddress + "`n"

			}
			
		

		Set-ADComputer $Computer.Name �Description $result
		
		echo $Computer.Name
		echo $result
	}
}
