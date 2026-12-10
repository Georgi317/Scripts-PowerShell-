$items = Get-WmiObject Win32_PerfFormattedData_PerfOS_Processor | select name 

write-host -NoNewline "{"
write-host -NoNewline "`"data`":["

$line =  "{`"{#CORE_ID}`":`"" + $items[0].Name + "`"}"
write-host -NoNewline $line

for($c = 1; $c -lt $items.Count; ++$c) {
 $line =  ",{`"{#CORE_ID}`":`"" + $items[$c].Name + "`"}"
 write-host -NoNewline $line
}

write-host -NoNewline "]"
write-host -NoNewline "}"
