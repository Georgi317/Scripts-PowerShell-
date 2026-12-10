$items = Get-WmiObject Win32_PageFileUsage | select * 

write-host -NoNewline "{"
write-host -NoNewline "`"data`":["

$line =  "{`"{#PAGEFILE_NAME}`":`"" + "\\??\\" + $items[0].Name.Replace("\","\\") + "`"" + ",`"{#PAGEFILE_SIZE}`":`"" + $items[0].AllocatedBaseSize + "`"}"
write-host -NoNewline $line

for($c = 1; $c -lt $items.Count; ++$c) {
 $line =  ",{`"{#PAGEFILE_NAME}`":`"" + "\\??\\" + $items[$c].Name + "`"" + ",`"{#PAGEFILE_SIZE}`":`"" + $items[$c].AllocatedBaseSize + "`"}"
 write-host -NoNewline $line
}

write-host -NoNewline "]"
write-host -NoNewline "}"
