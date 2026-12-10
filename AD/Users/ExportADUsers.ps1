#место поиска в АД
$searchBase="OU=ProfitUsers,DC=profit,DC=local"

#получаем список пользователей в контейнере OU=ProfitUsers,DC=profit,DC=local
#у которых совпадает город и непустая почта
$filter='{(mail -ne "null") -and (Enabled -eq "true")}'
#$filter="CN=Domain Users,CN=Users,DC=profit,DC=local"

#$usersList = Get-ADUser -SearchBase $searchBase -Filter {(mail -ne "null") -and (Enabled -eq "true") -and (SamAccountName -like "*.*")} -properties Department, Title
#$usersList = Get-ADUser -SearchBase $searchBase -Filter {(ipPhone -ne "null") -and (Enabled -eq "true") -and (SamAccountName -like "*.*") -and (l -like "Ростов-на-Дону")} -properties Department, Title, ipPhone, Company

$usersList = Get-ADUser -SearchBase $searchBase -Filter {(Enabled -eq "true") -and (SamAccountName -like "*.*") -and (ipPhone -ne "null") } -properties cn, Department, title, ipPhone, Company

$line=""

#echo $usersList

$n=1

#перебираем пользователей в полученном списке
foreach ($user in $usersList)
{ 
    $line=$user.SamAccountName +";" + $user.ipPhone

    #$line=$user.company
    #$line=$user.SamAccountName
    #$line= $user.Department + ", " + $user.Name + ", "  + $user.Title

    echo  $n $line # >> C:\Users\m.shekhovtsov\Desktop\AD.txt

    $n=$n+1


}    
