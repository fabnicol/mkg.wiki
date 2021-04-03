
Building an operating system from scratch on a running computer is a process that may involve safety and security hazards.     
Several procedures and techniques have been developed to keep these hazards under control, and hopefully very low.  

## Safety

### Keeping your running platform safe

Safety is generally thought of in terms of data integrity. Before running MKG on anything other than a container, a virtual machine or a live medium, it is generally a cautious move to backup the running platform.  
Dozens of successful (and some unsuccessful) builds show that the overall design of MKG, which delegates most of the building operations to VirtualBox machines, will keep your personal data away from potential risks, as most of the processes involved are encapsulated into virtual disks.
This said, mistakes happen and damage to data can possibly be caused by altering the scripts or running them in inappropriate contexts.
   
### So how to step up safety?
   
+ **Use Github Actions workflows** to avoid elevated rights 
   
  If you are ready to install software dependencies (see the list in the FAQ) and adjust virtual machine parameters yourself, a good option is not to run the `mkg` script, which needs administrative rights, but instead leverage to power of Github Actions workflows and stay away from elevated rights.     
  The present project workflow delivers a daily package, in the form of an ISO live CD, which comprises the minimal Gentoo install live medium together with the stage3 archive and the MKG build scripts. Releases are entirely automated by Github Actions from the public repository code, for both branches (master and gnome), and the output is signed and verified by Github. Checksums are available as release artifacts. The building process then unravels as indicated in the FAQ. VirtualBox machines can be run with user rights.     
  To create a CloneZilla installer, you will likewise download an ISO live medium automatically released, signed and verified by the Github Actions workflow of companion site clonezilla_with_virtualbox. Users will just have to replace the first ISO live CD in the first VirtualBox machine with this one to create an ISO installer, which can be burned to optical disk or copied to USB stick using `dd`. This last option is the only one that will require elevated rights to be achieved.
  
+ **Use Docker containers**   
   
  If you do not intend to experiment with MKG code (for example to increase the set of distributed software, change USE or ACCEPT_KEYWORDS values, etc.), have a go at the companion project [**mkg_docker_image**](https://github.com/fabnicol/mkg_docker_image). Docker images are released automatically, signed and verified by third-party workflows. They are based on official Docker Gentoo images, supplemented with extra software using the repository Dockerfile. They are made available:    
  + in the [Github Releases section](https://github.com/fabnicol/mkg_docker_image/releases), as automated output of Github Actions workflows,      
  + on [Docker Hub](https://hub.docker.com/repository/docker/fabnicol/mkg_docker_image/builds), as *autobuilds*      
  + or pulled from Docker Hub, using the standard invocation:   
`$ docker pull fabnicol/mkg_docker_image/branch:[tag]`     
where `branch:[tag]` is for the image version tag corresponding to a given branch.    
   
  To check the availability of version tags, have a look at the [Docker Hub repository](https://hub.docker.com/repository/docker/fabnicol/mkg_docker_image/tags?page=1&ordering=last_updated). Usually latest images are tagged **master:latest** for Plasma desktops or  **gnome:latest** for Gnome desktops.    
  
  You will just need to install VirtualBox kernel modules (and their dependencies) on your host computer, which may or may not imply installing the whole VirtualBox package on the host, depending on your platform and package manager. On Gentoo itself, you will just have to merge:  
   
    `app-emulation/virtualbox-modules app-emulation/docker`   
   
  Installing a full virtualization toolchain on your host will not be necessary, all dependencies, including the nested VirtualBox toolchain, being delegated to the Docker container.    
  Within the docker container, the VirtualBox machines will be protected from possible external hazards, and reciprocally the host will be mostly immune from potential hazards affecting the nested machines.     
  Some limitations currently apply to MKG within Docker containers:   
   
    + `qemu` and `guestfish`-based options (`share_root`, `shared_dir` and `hot_install`) are not (yet) supported.
    + all options that involve `chroot` are not available, i.e. `use_clonezilla_workflow=false`, `test_emerge` and `build_virtualbox`   
    + graphical interface display is not yet supported. 
      
+ **Rebuild Docker images and restrain container authorizations**     


You can also crank up security levels (perhaps beyond what is necessary for most users) by rebuilding from source code the same Docker image from the above Gentoo base images and the Dockerfile in the **mkg_docker_image** repository. Then you can optionally run the resulting image without elevated rights and add an extra protection layer, by using `x11docker`.  
   
## Security 

### Protecting data from unauthorized access

