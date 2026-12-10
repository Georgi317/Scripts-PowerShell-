# Параметры подключения
$remoteComputer = "ip адрес и доменное имя PC " # Замените на имя или IP-адрес удаленного ПК
$remotePath = "C:\путь что скачивать\" # Замените на путь к папке на удаленном ПК
$localFolder = "С:\путь куда класть файл и папки\" # Замените на путь к локальной папке

$logFile = "С:\Путь к лог файлу\logfile_Copy-Item_$(Get-Date -Format 'dd-MM-yyyy').txt" # Путь к файлу логов

# Получаем учетные данные для подключения
$domain = "домен" # Замените на ваш домен
$user = "имя пользователя" # Замените на ваше имя пользователя
$password = "пароль" # Замените на ваш пароль (или используйте Get-Credential для ввода пароля)

# Создаем SecureString для пароля
$securePassword = ConvertTo-SecureString $password -AsPlainText -Force
$credential = New-Object System.Management.Automation.PSCredential("$domain\$user", $securePassword)

# Логирование начала выполнения скрипта
Add-Content -Path $logFile -Value "[$(Get-Date)] Запуск скрипта для копирования файлов с удаленного ПК $remoteComputer."

# Создаем сессию
try {
    $session = New-PSSession -ComputerName $remoteComputer -Credential $credential
    Add-Content -Path $logFile -Value "[$(Get-Date)] Подключение к удаленному ПК $remoteComputer успешно."
} catch {
    Add-Content -Path $logFile -Value "[$(Get-Date)] Ошибка при подключении к удаленному ПК $remoteComputer : $_"
    exit
}

# Проверяем, существует ли локальная папка, если нет, создаем ее
if (-not (Test-Path -Path $localFolder)) {
    New-Item -ItemType Directory -Path $localFolder
    Add-Content -Path $logFile -Value "[$(Get-Date)] Создана локальная папка: $localFolder."
}

try {
    # Копируем файлы из удаленной папки в локальную
    Copy-Item -FromSession $session -Path $remotePath -Destination $localFolder -Recurse -Force
    Add-Content -Path $logFile -Value "[$(Get-Date)] Файлы успешно скопированы из $remotePath в $localFolder."
} catch {
    Add-Content -Path $logFile -Value "[$(Get-Date)] Ошибка при копировании файлов: $_"
} finally {
    # Закрываем сессию
    Remove-PSSession -Session $session
    Add-Content -Path $logFile -Value "[$(Get-Date)] Сессия закрыта."
}
