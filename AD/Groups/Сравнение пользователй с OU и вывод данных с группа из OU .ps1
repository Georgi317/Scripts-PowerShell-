# Вывод данных о последней авторизации пользователей 
$InactiveDays = (Get-Date).AddMonths(-2)

# Проверяем, есть ли пользователи, соответствующие критериям
$users = Get-ADUser -SearchBase 'DC=profit,DC=local' -Filter { LastLogonTimeStamp -lt $InactiveDays -and Enabled -eq $true } -Properties LastLogonTimeStamp

# Проверяем количество найденных пользователей
if ($users.Count -eq 0) {
    Write-Host "Не найдено пользователей, соответствующих критериям."
}
else {
    $users | Select-Object Name, SamAccountName, @{Name = "Date"; Expression = { [DateTime]::FromFileTime($_.LastLogonTimeStamp).ToString('dd-MM-yyyy') } } | Export-Csv -NoTypeInformation -Encoding utf8 -Delimiter "," W:\Skripts\logs\ADPC\User_logon.csv 
    Write-Host "Данные экспортированы в файл."
}

#Сбор данных с контроллеров домена о ПК в которые более какого то времени не логинились
$InactiveDays = (Get-Date).addmonths(-30);
Get-ADComputer -SearchBase 'DC=profit,DC=local' -Filter { LastLogonTimeStamp -lt $InactiveDays -and enabled -eq $true } -Properties LastLogonTimeStamp `
| select-object samaccountname, @{Name = "Date"; Expression = { [DateTime]::FromFileTime($_.lastLogonTimestamp).ToString('dd-MM-yyyy') } } `
| Export-Csv -NoTypeInformation -Encoding utf8 -delimiter "," W:\Skripts\logs\ADPC\PC_logon.csv


# отправка уведомлений 
$Message = new-object Net.Mail.MailMessage 
$smtp = new-object Net.Mail.SmtpClient("smtp.pr-lg.ru", 25) 
$smtp.Credentials = New-Object System.Net.NetworkCredential("it.robot@pr-lg.ru", "oztYWYl6FNE"); 
$smtp.EnableSsl = $true 
$smtp.Timeout = 400000
$Message.From = "it.robot@pr-lg.ru" 
$str = "g.legutin@pr-lg.ru"
$Message.To.Add($str) 
$Message.Subject = "Отчет о последней авторизации пользователей и компьютеров "
$Message.Body = "Отчет о последней авторизации пользователей и компьютеров готов."
$Message.Attachments.Add("W:\Skripts\logs\ADPC\User_logon.csv, W:\Skripts\logs\ADPC\PC_logon.csv") 
$smtp.Send($Message)


