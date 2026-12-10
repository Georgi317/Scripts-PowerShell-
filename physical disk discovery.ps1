$items = Get-WmiObject Win32_PerfFormattedData_PerfDisk_PhysicalDisk | select * 

write-host -NoNewline "{"
write-host -NoNewline "`"data`":["

$line =  "{`"{#PDISK_NAME}`":`"" + $items[0].Name + "`"}"
write-host -NoNewline $line

for($c = 1; $c -lt $items.Count; ++$c) {
 $line =  ",{`"{#PDISK_NAME}`":`"" + $items[$c].Name + "`"}"
 write-host -NoNewline $line
}

write-host -NoNewline "]"
write-host -NoNewline "}"
