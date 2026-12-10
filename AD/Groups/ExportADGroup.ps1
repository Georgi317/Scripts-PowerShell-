$filterADgroups = "OU=Servers,OU=Trassir,OU=Groups,DC=ваш домен,DC=ваш домен"
$serverAD = "Ваш домен"

$out_file = "C:\путь куда экспортировать файл с группами AD\exportAdGroup.csv"

#получаю группы, в определённом OU
$adGroups = Get-ADGroup -Server $serverAD -Filter * -Properties name, DistinguishedName | Where-Object { $_.DistinguishedName.Contains($filterADgroups) } 

foreach ($group in $adGroups) {

    $dnGr = $group.DistinguishedName
    $dnGr = $dnGr.Replace($filterADgroups, "")
    #если группа находится в OU=Groups
    if ($dnGr.Contains("Groups")) {

        #получаю группы в которых она состоит
        $grMemberShip = Get-ADPrincipalGroupMembership $group

        #перебирю и вывожу в файл
        foreach ($memSh in $grMemberShip) {
            $str = $group.Name + ";" + $memSh.name + ";"

            Write-Output  $str | Out-File -Append $out_file
        }

    }
}
