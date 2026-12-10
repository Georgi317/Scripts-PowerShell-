# Имя группы Active Directory
$GroupName = "Users"

# Путь для сохранения списка пользователей
$OutputFile = "C:\GroupUsers.csv"

# Получение списка пользователей из группы
try {
    $GroupMembers = Get-ADGroupMember -Identity $GroupName -Recursive | Where-Object { $_.ObjectClass -eq "user" }
    if ($GroupMembers.Count -eq 0) {
        Write-Host "No users found in the group $GroupName." -ForegroundColor Yellow
        Exit
    }

    # Формирование данных для экспорта
    $ExportData = $GroupMembers | ForEach-Object {
        [PSCustomObject]@{
            Name = $_.Name
            SamAccountName = $_.SamAccountName
            DistinguishedName = $_.DistinguishedName
        }
    }

    # Сохранение в CSV
    $ExportData |  Export-Csv -Path $OutputFile -NoTypeInformation -Encoding UTF8
    Write-Host "User list exported to $OutputFile" -ForegroundColor Green
} catch {
    Write-Host "Error occurred: $_" -ForegroundColor Red
}
