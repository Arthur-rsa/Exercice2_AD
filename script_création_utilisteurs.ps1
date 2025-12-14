$csv = Import-Csv "C:\utilisateurs.csv"
$pass = ConvertTo-SecureString "Azerty_2025!" -AsPlainText -Force

foreach ($u in $csv) {
    $login = ($u.prénom + "." + $u.nom).ToLower()
    
    New-ADUser -Name "$($u.prénom) $($u.nom)"
        -SamAccountName $login
        -UserPrincipalName "$login@laplateforme.io"
        -AccountPassword $pass
        -Enabled $true
        -ChangePasswordAtLogon $true
    
    for ($i = 1; $i -le 6; $i++) {
        $g = $u."groupe$i"
        if ($g -and $g.Trim() -ne "") {
            $groupName = $g.Trim()
            if (-not (Get-ADGroup -Filter {Name -eq $groupName} -ErrorAction SilentlyContinue)) {
                New-ADGroup -Name $groupName -GroupScope Global
            }
            Add-ADGroupMember -Identity $groupName -Members $login
        }
    }
}