# Параметры подключения
$remoteComputer = "test-pc" 
$remotePath = "C:\путь к файлу который нужно удалить на удаленной стороне" 
$logFile = "С:\путь к лог файлу\logfile_Delete-Item_$(Get-Date -Format 'dd-MM-yyyy').txt" 

# Получаем учетные данные для подключения
$domain = "домен" 
$user = "логин" 
$password = "пароль" 

# Создаем SecureString для пароля
$securePassword = ConvertTo-SecureString $password -AsPlainText -Force
$credential = New-Object System.Management.Automation.PSCredential("$domain\$user", $securePassword)

# Логирование начала выполнения скрипта
Add-Content -Path $logFile -Value "[$(Get-Date)] Запуск скрипта для удаления файлов на удаленном ПК $remoteComputer."

# Создаем сессию
try {
    $session = New-PSSession -ComputerName $remoteComputer -Credential $credential
    Add-Content -Path $logFile -Value "[$(Get-Date)] Подключение к удаленному ПК $remoteComputer успешно."
} catch {
    Add-Content -Path $logFile -Value "[$(Get-Date)] Ошибка при подключении к удаленному ПК $remoteComputer : $_"
    exit
}

try {
    # Удаляем файлы в удаленной папке
    Invoke-Command -Session $session -ScriptBlock {
        param($path)
        Remove-Item -Path $path\* -Recurse -Force
    } -ArgumentList $remotePath
    Add-Content -Path $logFile -Value "[$(Get-Date)] Файлы успешно удалены из $remotePath."
} catch {
    Add-Content -Path $logFile -Value "[$(Get-Date)] Ошибка при удалении файлов: $_"
} finally {
    # Закрываем сессию
    Remove-PSSession -Session $session
    Add-Content -Path $logFile -Value "[$(Get-Date)] Сессия закрыта."
}
