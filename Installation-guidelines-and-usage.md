## Installation guidelines and usage

* Clone or unpack  
* Check possible options and option defaults by calling: `mkgentoo.sh help` 

**USAGE:**  
**mkgentoo**  [[switch=argument]...]  filename.iso  [1]  
**mkgentoo**  [[switch=argument]...]                [2]  
**mkgentoo**  help[=md]                             [3]  
    
    
Usage [1] creates a bootable ISO output file with a current Gentoo distribution.  
Usage [2] creates a VirtualBox VDI dynamic disk and a virtual machine with name Gentoo.  
Usage [3] prints this help, in markdown form if argument 'md' is specified.  
Warning: you should have at least 55 GB of free disk space in the current directory or in vmpath if specified.  
   
## In a nutshell

* To create a bootable ISO run with root privileges:     
     `# mkgentoo.sh  full/path/to/ISO/file`  
     
* To burn to DVD run:     
     `# mkgentoo.sh  full/path/to/ISO/file burn`   (if there is only one optical disc writer to your platform).  
     
* To supervise the VM run in the VirtualBox graphical user interface, add `vmtype=gui` to commandline. By default, the virtual machine runs silently.  

## Other options   

* The default user is **fab** with password **dev20** (same as root). You can
  specify other choices by adding `nonroot_user=name_of_user` and
  `passwd=password_of_user` to commandline.

* To create a direct install of Gentoo to e.g. block device `/dev/sdc` add `usb_device=/dev/sdc` to commandine.  

* To create a USB stick CloneZilla installer (or recovery medium) on device `/dev/sdf` add `usb_installer=/dev/sdf` to commandline  

* To process a VM disk already created at a prior stage into an ISO file and/or external device installation, add `from_vm=true vm=name-of-virtual-machine`, with sdX the device identifier, to the requested options (ISO creation and/or `usb_installer=...`  and/or `burn`)

* To process an already created Gentoo install on a disk into an ISO file and/or a USB-stick CloneZilla installer add: `from_device=true usb_device=/dev/sdX` and the requested options (`usb_installer=...`, ISO file and/or `burn`)

* Likewise to process an already created ISO installer into a USB stick CloneZilla installer and/or burn the ISO to DVD add `from_iso=true`. Direct installation to device from iso is currently not supported: please use the ISO (e.g. burned to DVD) to create the installed OS.

* The project comes in with a default kernel configuration file (.config)
  adapted from the Ubuntu 20.04 platform. This configuration may be averall
  too overloaded with unnecessary built-in drivers but will come in handy to
  many users. Should you wish a lighter, possibly more reactive kernel, please
  add your configuration file with option:
      `kernel_config=/path/to/cutom/config/file`

* If your PC was made prior to 2015, its processor may not enable
  the AVX2 register, which is set as a global compiling option.
  In this case you should tweak the building process by adding:   
  `cflags="-core2 -O2"` to commandline, if your processor is at least
  CORE2-compatible, otherwise just cflags="-O2".      

* For COREi7 and higher-end processors, you may tweak the `cflags` option
  at your own risk. A good option is `cflags="-native -O2"`.    
  
* You can optionnay build a patched version of VirtualBox. This version will noticeably speed up direct install of the OS to external block devices (thanks to a patch against `vbox-img`). You will have to manually add the root directory to your PATH variable and either uninstall the vanilla version of VirtualBox or place the root directory in the PATH so that the patched version gainst precedence.  
