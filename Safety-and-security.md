
Building an operating system from scratch on a running computer is a process that may involve safety and security hazards.     
Several procedures and techniques have been developed to keep these hazards under control, and hopefully very low.  

## Safety

### Keeping your running platform safe

Safety is generally thought of in terms of data integrity. Before running MKG on anything other than a container, a virtual machine or a live medium, it is generally a cautious move to backup the running platform.  
Dozens of successful (and some unsuccessful) builds show that the overall design of MKG, which delegates most of the building operations to VirtualBox machines, will keep your personal data away from potential risks, as most of the processes involved are encapsulated into virtual processes.
This said, mistakes happen and damage to data that can possibly be caused by altering the scripts or running them in inappropriate contexts.
   
### So how to step up safety?
   
+ If you are ready to install software dependencies (see the list in the FAQ) and adjust virtual machine parameters yourself, a good option is not to run the `mkg` script but and instead leverage to power of Github Actions workflows.   
  
+ If you do not intend to experiment with MKG code (for example to increase the set of distributed software, change USE or ACCEPT_KEYWORDS values, etc.), have a go at the **Docker image**. You will just need to install VirtualBox kernel modules (and their dependencies) on your host computer, which may or may not imply to install the whole VirtualBox package on the host, depending on your platform and package manager. 
On Gentoo itself, you will just have to install `app-emulation/virtualbox-modules app-emulation/docker`, and installing a full virtualization toolchain on your host will not be necessary, all dependencies, including the nested VirtualBox toolchain, being delegated to the Docker container.    
   
## Security 

### Protecting data from unauthorized access

