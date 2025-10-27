# Enable iSCSI service
Set-Service -Name MSiSCSI -StartupType Automatic
# Start iSCSI service
Start-Service MSiSCSI
# Add iSCSI target Portal
New-IscsiTargetPortal -TargetPortalAddress "XXX.XXX.XXX.XXX"
# Discover targets
Get-IscsiTarget
# Set the CHAP auth secret (replace with your actual username/password from Synology)
Set-IscsiChapSecret -ChapSecret "YourPassword"
# Connect to target (make it persistent across reboots)
Connect-IscsiTarget -NodeAddress "<insert-full-iqn>" -IsPersistent $true -IsMultipathEnabled $false -AuthenticationType ONEWAYCHAP -ChapUsername "CHAP_User" -ChapSecret "CHAP_Pass"
# Verify connection by displaying connection details
Get-IscsiSession
