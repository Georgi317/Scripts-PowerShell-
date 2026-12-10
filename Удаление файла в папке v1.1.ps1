# Запуск таймера
$watch = [System.Diagnostics.Stopwatch]::StartNew()
$watch.Start()

# Путь к файлу логов
$logFile = "W:\Skripts\logs\logfiles\logfile_ActivPOS_$(Get-Date -Format 'dd-MM-yyyy').txt"

# Пишем директорию, где лежат файлы
$folderPath = "путь к директории где нужно удалять файлы"
# Указываем ключевое поле, по которому будем сравнивать и удалять файлы 
$searchTerm = "название файла"

# Получаем список файлов в директории
$files = Get-ChildItem -Path $folderPath -File

# Инициализируем счетчик удаленных файлов
$removedFilesCount = 0

# Логирование начала работы скрипта
Add-Content -Path $logFile -Value "[$(Get-Date)] Запуск скрипта для удаления файлов, содержащих ключевое слово: $searchTerm."

# Перебираем файлы, чтобы после смотреть что внутри и удалять потом, если совпадет ключевое слово. 
foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName
    # Если есть ключевое слово, то удаляем файл
    if ($content -like "*$searchTerm*") {
        Remove-Item -Path $file.FullName -Force
        # Пишем, что файл удален
        Add-Content -Path $logFile -Value "[$(Get-Date)] Удален файл: $($file.FullName)"
        $removedFilesCount++
    } else {
        # Пишем, что в файле нет ключевого слова
        Add-Content -Path $logFile -Value "[$(Get-Date)] Ключевое слово не найдено в файле: $($file.FullName)"
    }
}

# Выводим статистику о количестве удаленных файлов
Add-Content -Path $logFile -Value "[$(Get-Date)] Количество удаленных файлов: $removedFilesCount"

#Остановка таймера и вывод времени выполнения скрипта
$watch.Stop() 
Write-Host "Время выполнения скрипта $($watch.Elapsed)"

