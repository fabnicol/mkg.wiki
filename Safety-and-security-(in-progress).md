
Building an operating system from scratch on a running computer is a process that may involve safety and security hazards.     
Several procedures and techniques have been developed to keep these hazards under control, and hopefully very low.  

## Safety

### Keeping your running platform safe

Safety is generally thought of in terms of data integrity. Before running MKG on anything other than a container, a virtual machine or a live medium, it is generally a cautious move to backup the running platform.  
Dozens of successful (and some unsuccessful) builds show that the overall design of MKG, which delegates most of the building operations to VirtualBox machines, will keep your personal data away from potential risks, as most of the processes involved are encapsulated into virtual disks.
This said, mistakes happen and damage to data can possibly be caused by altering the scripts or running them in inappropriate contexts.
    
Running software should request only the minimal rights necessary for execution. You can run MKG without elevated rights provided that you use at least the present site workflow and avoid directly installing to block device or, more generally, using options that involve `mount` or `chroot` operations.   
   
To step up safety, you may wish to consider the following techniques:      
   
+ **Using Github Actions workflows**
   
  If you are ready to install software dependencies (see the list in the FAQ) and adjust virtual machine parameters yourself, a good option is not to run the `mkg` script, which needs administrative rights, but instead leverage to power of Github Actions workflows and stay away from elevated rights.     
  The present project workflow delivers a [daily package](https://github.com/fabnicol/mkg/releases/tag/release-master), in the form of an ISO live CD, which comprises the minimal Gentoo install live medium together with the stage3 archive and the MKG build scripts. Releases are entirely automated by Github Actions from the public repository code, for both branches (master and gnome), and the output is signed and verified by Github. Checksums are available as release artifacts. The building process then unravels as indicated in the FAQ. VirtualBox machines can be run with user rights.     
  To create a CloneZilla installer, you will likewise download an ISO live medium automatically released, signed and verified by the Github Actions workflow of companion site [clonezilla_with_virtualbox](https://github.com/fabnicol/clonezilla_with_virtualbox/releases/tag/master). Users will just have to replace the first ISO live CD in the first VirtualBox machine with this one to create an ISO installer, which can be burned to optical disk or copied to USB stick using `dd`. This last option is the only one that will require elevated rights to be achieved.
  
+ **Using x11docker**  
  
  Using workflows makes it possible to run containers *without* elevated rights and add an extra protection layer, by using `x11docker` or advanced docker options that deprive the container of some capabilities that may not be necessary.     
         
+ **Rebuilding Docker images**     
  
  You can also crank up security levels (perhaps beyond what is necessary for most users) by rebuilding from source code the same Docker image from the above Gentoo base images and the Dockerfile in the **mkg_docker_image** repository. 
      
## Security 
  
### Protecting data from unauthorized access

