# Запуск таймера
$watch = [System.Diagnostics.Stopwatch]::StartNew()
$watch.Start()

# Получаем все компьютеры из указанной OU
$Computers = Get-ADComputer -Filter * -SearchBase "OU=UsersPC,OU=ProfitComputers,dc=profit,dc=local"

# Массив имен компьютеров, которые нужно исключить
$excludedComputers = @(
    "HUT-KPP2", "KMV-KASSA"
    "BAT-KASSA", "NVR-KASSA "
    "KRD-KASSA", "KRD-LDC-KASSA"
    "RND-OPERAC2", "RND-BEL-KASSA"
    "SECURITY-KMV", "VLG-KASSA"
    "VKZ-KASSA", "MKP-KASSA"
    "SMF-KASSA", "VRN-KASSA"
    "SCH-KASSA", "AST-KASSA"
    "MHK-SECURITY", "MHK-KPP2"
    "RND-DOV-KASSA", "HUT-KASSA"
    "S-LITOVKA-HUT", "RND-TEH-KASSA"
    "SECURITY-KPP2", "A-KOTLIAROV-HUT"
    "SECURITY-KPP1", "RND-TEACH-ROOM"
    "NVR-KASSA", "ST-KASSA"
    "KRP-KASSA", "KRP-KASSA"
    "BAT-KPP1-PC", "BAT-SPEC-SB"
    "BAT-KPP1-PC", "R-TAN-SHO-VAN-2"
    "BAT-PDD", "BAT-KPP2"
    "BAT-KPP1-PC2", "ANP-KASSA"
    "V-MIROSHNICHENKO", "BAT-KPP1-PC1"
    "BAT-KPP-SB"
)


Foreach ($Computer in $Computers) {
    # Проверяем, есть ли имя компьютера в списке исключений
    if ($excludedComputers -contains $Computer.Name) {
        Write-Host "Пропускаем компьютер: $($Computer.Name)"
        continue
    }

    if (Test-Connection -ComputerName $Computer.Name -Count 1 -Quiet) {
        $UserName = (Get-WmiObject -ComputerName $Computer.Name Win32_ComputerSystem).Username
        if ($UserName) {
            $UserName = $UserName.Replace("PROFIT\", "")
            $UserName = $UserName.Replace(".", "-")

            $ComputerName = $Computer.Name

            if ($UserName.ToUpper() -ne $Computer.Name.ToUpper()) {
                $multistring = "netdom renamecomputer $ComputerName /newname:$UserName /userd:profit.local\a.naumenko /passwordd:pswd"
                $multistring | Out-File "C:\NamePC\$UserName.txt" -Encoding Oem
                Write-Host "Команда для переименования записана для компьютера: $ComputerName"
            }
        }
    }
    else {
        Write-Host "Не удалось подключиться к компьютеру: $($Computer.Name)."
    }
}




#Архивирование файлафайлов 
Compress-Archive -Path "C:\NamePC" -DestinationPath "C:\NamePC\NamePC.zip" -CompressionLevel Optimal

# отправка уведомлений 
$Message = new-object Net.Mail.MailMessage 
$smtp = new-object Net.Mail.SmtpClient("smtp.pr-lg.ru", 25) 
$smtp.Credentials = New-Object System.Net.NetworkCredential("it.robot@pr-lg.ru", "oztYWYl6FNE"); 
$smtp.EnableSsl = $true 
$smtp.Timeout = 400000
$Message.From = "it.robot@pr-lg.ru"
$str = "a.naumenko@pr-lg.ru"
$Message.To.Add($str) 
$Message.Subject = "Файлы с неправельным именем PC и командой для переименовывания"
$Message.Attachments.Add("C:\NamePC\NamePC.zip")  
$smtp.Send($Message)

Write-Output "Письмо отправлено адресату на почту $str "



# Остановка таймера и вывод времени выполнения скрипта
$watch.Stop() 
Write-Host "Время выполнения скрипта $($watch.Elapsed)" 
