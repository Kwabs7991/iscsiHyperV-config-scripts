# Find the new disk
Get-Disk | Where-Object {$_.PartitionStyle -eq 'RAW'}
#OR
# Check if the iSCSI disk appears
# Get-Disk | Where-Object {$_.BusType -eq 'iSCSI'}

#---------------------------------------------------------------------
#---------------------------------------------------------------------

# Bring disk online
Set-Disk -Number 2 -IsOffline $false

# Initialize it (GPT for >2TB support)
Initialize-Disk -Number 2 -PartitionStyle GPT

# Create partition and format
New-Partition -DiskNumber 2 -UseMaximumSize -DriveLetter V | Format-Volume -FileSystem NTFS -NewFileSystemLabel "VM-Storage" -Confirm:$false
