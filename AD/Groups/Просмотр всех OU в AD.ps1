#Запуск таймера
$watch = [System.Diagnostics.Stopwatch]::StartNew()
$watch.Start()

# Получаем все OU из Active Directory
$organizationalUnits = Get-ADOrganizationalUnit -Filter * -Properties Name, DistinguishedName

# Создаем список для хранения информации о OU
$ouList = @()

# Выводим информацию о каждой OU и собираем данные в список
foreach ($ou in $organizationalUnits) {
    Write-Output "Имя OU: $($ou.Name)"
    Write-Output "DN: $($ou.DistinguishedName)"
    Write-Output "--------------------------"  # Разделитель между OU
    
    # Добавляем данные в список
    $ouList += [PSCustomObject]@{
        Name = $ou.Name
        DistinguishedName = $ou.DistinguishedName
    }
}

# Указываем путь к выходному CSV файлу
$outputFile = "W:\Skripts\logs\ADPC\OUsInfo.csv"  # Замените на нужный путь

# Экспортируем информацию в CSV файл
$ouList | Export-Csv -Path $outputFile -NoTypeInformation -Encoding UTF8

Write-Output "Данные успешно экспортированы в файл: $outputFile"


#Остановка таймера и вывод времени выполнения скрипта
$watch.Stop() 
Write-Host "Время выполнения скрипта $($watch.Elapsed)"
