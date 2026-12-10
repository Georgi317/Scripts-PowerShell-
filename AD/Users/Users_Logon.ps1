#Вывод данных о последней авторизации пользователей 
$InactiveDays = (Get-Date).addmonths(-2);
#+$InactiveDays = (Get-Date);
Get-ADUser -SearchBase 'DC=profit,DC=local' -Filter { LastLogonTimeStamp -lt $InactiveDays -and enabled -eq $true } -Properties LastLogonTimeStamp `
| select-object name, samaccountname, @{Name = "Date"; Expression = { [DateTime]::FromFileTime($_.lastLogonTimestamp).ToString('dd-MM-yyyy') } } `
| Export-Csv -NoTypeInformation -Encoding utf8 -delimiter ","W:\Skripts\logs\ADPC\User_logon.csv 

#отправка уведомлений и выбор действий 
$wshell = New-Object -ComObject Wscript.Shell
#$Output = $wshell.Popup("Скрипт формирования отчета выполнен")
$Output = $wshell.Popup( "Отчет о последней авторизации пользователей готов, открыть его", 0, "Отчет готов", 4 + 32)
switch ($Output) {
    7 {explorer W:\Skripts\logs\ADPC\User_logon.csv  }
    6 {
        
        $Message = new-object Net.Mail.MailMessage 
        $smtp = new-object Net.Mail.SmtpClient("smtp.pr-lg.ru", 25) 
        $smtp.Credentials = New-Object System.Net.NetworkCredential("it.robot@pr-lg.ru", "oztYWYl6FNE"); 
        $smtp.EnableSsl = $true 
        $smtp.Timeout = 400000
        $Message.From = "it.robot@pr-lg.ru" 
        $str = "g.legutin@pr-lg.ru"
        $Message.To.Add( $str ) 
        $Message.Subject = "Отчет о последней авторизации пользователей "
        $Message.Body = "Отчет о последней авторизации пользователей готов."
        $Message.Attachments.Add( "W:\Skripts\logs\ADPC\User_logon.csv") 
        $smtp.Send($Message)
    }
   
    2 { $wshell.Popup('Окуел?') }
    #default { $wshell.Popup('Неверный ввод') } 
} 
