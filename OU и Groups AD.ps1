#Get-ADOrganizationalUnit -Filter 'Name -like "*"' | Format-Table Name, DistinguishedName -A
#Get-ADOrganizationalUnit  -Identity 'OU=Trassir,OU=Groups,DC=profit,DC=local' | Format-Table Name,Country,PostalCode,City,StreetAddress,State -A

#Get-ADOrganizationalUnit -LDAPFilter '(name=*)' -SearchBase 'OU=nvr-bat1,OU=Servers,OU=Trassir,OU=Groups,DC=profit,DC=local' -SearchScope OneLevel | Format-Table Name,Country,PostalCode,City,StreetAddress,State

#Get-ADGroupMember -Identity "*" | Format-Table name


      

     #Отправляем запрос и сохраняем его в переменные для последующей работы
     try
         {
            #Отправляем запрос Invoke-WebRequest и берем параметры Name и DistinguishedName
            $Response = Get-ADOrganizationalUnit -Filter 'Name -like "*"' 

            #Записываем в переменные Name и DistinguishedName
            $Name = $Response.Name
            $DistinguishedName = $Response.DistinguishedName
          } 

      #Вылавлием необходимые нам данные
      catch 
            {
              $Name = $_.Exception.Response.Name.value__
              $DistinguishedName=$_.Exception.Response.DistinguishedName.value__
             }

      #Выводим полученые данные
     # $Name
     # $DistinguishedName

Write-Host  $Name $DistinguishedName
