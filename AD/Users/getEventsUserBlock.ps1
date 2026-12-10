$Username = 'a.knyazev'
Get-ADDomainController -fi * | Select-Object -exp hostname | ForEach-Object {
    $GweParams = @{
        'Computername' = $_
        'LogName'      = 'Security'
        'FilterXPath'  = "*[System[EventID=4740] and EventData[Data[@Name='TargetUserName']='$Username']]"
    }
    echo @Name
    $Events = Get-WinEvent @GweParams
    $Events | ForEach-Object { $_.Computer + " " + $_.Properties[1].value + ' ' + $_.TimeCreated }
}
