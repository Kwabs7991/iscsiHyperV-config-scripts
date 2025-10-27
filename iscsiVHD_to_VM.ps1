# Creating the VM with specifed dir and memory when created
New-VM -Name "<VM-Assigned-Name>" -Generation 2 -Path "V:\Hyper-V\Virtual Machines" -MemoryStartupBytes 2GB

# Configure CPU with 2 processors
Set-VMProcessor -VMName "<VM-Assigned-Name>" -Count 2

# Enable Dynamic Memory with min and max
Set-VMMemory -VMName "<VM-Assigned-Name>" -DynamicMemoryEnabled $true -MinimumBytes 512MB -MaximumBytes 4GB

# Create the VHD with specified VHD size set to Dynamic
New-VHD -Path "V:\Hyper-V\Virtual Hard Disks\<VM-Assigned-Name>.vhdx" -SizeBytes 35GB -Dynamic

# Attaching the configured VHD to VM
Add-VMHardDiskDrive -VMName "<VM-Assigned-Name>" -Path "V:\Hyper-V\Virtual Hard Disks\<VM-Assigned-Name>.vhdx"

# Creating a DVD Drive and attaching Windows ISO to it
Add-VMDvdDrive -VMName "<VM-Assigned-Name>" -Path "C:\ISOs\WindowsServer2022.iso"

# Start the VM
Start-VM -VMName "<VM-Assigned-Name>"
