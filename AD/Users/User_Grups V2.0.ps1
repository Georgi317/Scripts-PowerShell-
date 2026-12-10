

# Вывод данных о группах для конкретного пользователя 
$userName = "g.legutin"  # Замените на нужное имя пользователя
$user = Get-ADUser -Filter {SamAccountName -eq $userName}
#Куда экспортировать файл 
$outputFile = "W:\Skripts\GroupsInfo_$userName.txt"

if ($user) {
    Add-Content -Path $outputFile -Value "users: $($user.Name)"
    Add-Content -Path $outputFile -Value "Grups:"
    $groups = Get-ADPrincipalGroupMembership $user | Select-Object Name
    foreach ($group in $groups) {
        Add-Content -Path $outputFile -Value "- $($group.Name)"
    }
    Add-Content -Path $outputFile -Value "----------------"
} else {
    Add-Content -Path $outputFile -Value "Пользователь $userName не найден."
}

Write-Output "W: $outputFile"
