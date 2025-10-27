## Create folders for VM files

# Root directory for Hyper-V files
New-Item -Path "V:\Hyper-V" -ItemType Directory

# This is typically where Hyper-V stores the VM Config files (e.g., .vmcx, .vmrs).
New-Item -Path "V:\Hyper-V\Virtual Machines" -ItemType Directory

#This is where virtual Hard Disk files (e.g., .vhdx files) are stored for your VMs.
New-Item -Path "V:\Hyper-V\Virtual Hard Disks" -ItemType Directory
