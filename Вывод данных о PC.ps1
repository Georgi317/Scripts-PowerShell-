# Получение информации
$ipAddress = (Get-NetIPAddress -AddressFamily IPv4).IPAddress
$macAddress = (Get-NetAdapter | Where-Object { $_.Status -eq 'Up' }).MacAddress
$computerName = $env:COMPUTERNAME
$userName = $env:USERNAME
$sessionTime = (Get-WmiObject Win32_Session | ForEach-Object { $_.ConvertToDateTime($_.StartTime) }).ToString("yyyy-MM-dd HH:mm:ss")
$bootTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime.ToString("yyyy-MM-dd HH:mm:ss")

# Создание папки на рабочем столе
$desktopPath = [System.IO.Path]::Combine($env:USERPROFILE, 'Desktop')
$newFolderPath = Join-Path -Path $desktopPath -ChildPath 'инфа о компе'
New-Item -Path $newFolderPath -ItemType Directory -Force | Out-Null

# Путь к файлу
$filePath = Join-Path -Path $newFolderPath -ChildPath 'все тут, брат.txt'

# Запись информации в файл
@"
IP: $ipAddress
MAC: $macAddress
Имя компа: $computerName
Имя юзера: $userName
Текущая сессия: $sessionTime
время включения: $bootTime
"@ | Out-File -FilePath $filePath -Force

Write-Host "Информация сохранена в файл: $filePath"
