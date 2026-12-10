

#место поиска в АД
$identity="CN=VPN Middle access,OU=Access VPN,OU=Groups,DC=profit,DC=local"

#получаем список пользователей в контейнере 
#у которых совпадает город и непустая почта
$filter='{(mail -ne "null") -and (Enabled -eq "true")}'
#$filter="CN=Domain Users,CN=Users,DC=profit,DC=local"

$membersList = Get-ADGroupMember -Identity $identity
$line="" 


#перебираем пользователей в полученном списке
foreach ($member in $membersList)
{ 
    $user = Get-ADUser -Filter * -SearchBase $member.distinguishedName -properties Department, Title, mail
    
    $line= $user.SamAccountName + ", " +  $user.mail + ", " + $user.Name + ", " + $user.Department + ", " + $user.Title

    echo $line >> C:\Users\m.shekhovtsov\Desktop\Middle.txt
}
 
