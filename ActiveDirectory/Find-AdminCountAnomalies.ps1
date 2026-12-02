# Finds accounts with adminCount=1 (ever a member of a protected group, e.g.
# Domain Admins) that are NOT currently in a protected group - AdminSDHolder
# stops re-applying the protected ACL once removed, so these often carry
# stale admin-level permissions nobody remembers to clean up.

$protectedGroups = @('Domain Admins', 'Enterprise Admins', 'Schema Admins', 'Administrators', 'Account Operators', 'Backup Operators', 'Print Operators', 'Server Operators')

Get-ADUser -Filter {adminCount -eq 1} -Properties adminCount, MemberOf |
    Where-Object {
        $groups = $_.MemberOf | ForEach-Object { (Get-ADGroup $_).Name }
        -not ($groups | Where-Object { $protectedGroups -contains $_ })
    } |
    Select-Object SamAccountName, DistinguishedName |
    Export-Csv -NoTypeInformation -Path "$pwd\adminsdholder-stale-accounts.csv"

Write-Host "Wrote adminsdholder-stale-accounts.csv - these accounts likely still inherit a privileged ACL despite no current group membership."
