# Gentoo-light
## A light Gentoo distribution for GNU/Linux developers            

### Purpose

This software is a set of simple scripts to automate the installation of
Gentoo GNU/Linux. It follows [the official AMD64 install handbook](https://wiki.gentoo.org/wiki/Handbook:AMD64/fr), with a
limited number of configuration options. It creates a KDE Plasma platform
compiled out of the latest available sources in the stable branch,
with only a handful of packages belonging to the testing branch.

### Output

The output is an ISO installation file that can be used to burn a DVD
or create a bootable USB stick using dd under *nix platforms of [Rufus](https://rufus.ie/)
on Windows.     
**WARNING**: The install media will wipe out all data on the Desktop
main disc (/dev/sda). It leaves no choice of the target disk and runs
**non-interactively** from beginning to end.   
Use it with care and only if you want to do a fresh install of your main PC disk.
You have been warned.   

### Target

This software is targeted at users who love Gentoo but want to spare
some time installing their favourite platform.

It is more specifically geared towars data science, with R installed along with 
a reasonably complete set of R libraries and the free version of the [RStudio](https://rstudio.com/) 
IDE.

Other software included are [Libreoffice](https://www.libreoffice.org/download/download/) and [Okular](https://okular.kde.org/), a complete [TeX Live](https://www.tug.org/texlive/)
distribution for PDF-report creation, and core libraries of the [Qt5 platform](https://www.qt.io).

## Prerequisites

This software is designed to work on *nix platforms. It has only been
tested under GNU/Linux (Ubuntu-20.04).

For the time being, supported configurations should include the
following features:  

* 64-bit processor of the AMD64 (x86_64).  
* Intel or Nvidia-compatible video card.
* Pre-installed software:
  - A prior VirtualBox install (preferably complete with extpack package
  and guest additions, other configurations have not been tested), version
  6.1 (or later)  
  - A complete install of [CloneZilla](https://clonezilla.org/) with its own
    dependencies. Debian packages can be used.  
  - Bash and squashfs  
  - Tar available with xz-compression 
  - mkisofs (from [cdrtools](https://downloads.sourceforge.net/cdrtools/cdrtools-3.02a09.tar.bz2))  
  - wget  
  - mountpoint  
  - rsync.  
* A working, preferably wired, direct internet connection (firewalls
  are not supported).  
* At least 55 GB of spare disk space if the custom-made `vbox-img` tool patched
  from VirtualBox sources work on your platform. Otherwise, 100 GB of spare
  disk space.
* A removable USB storage device (USB stick or external USB drive) with at least
  55 GB of reachable space if Gentoo is to be directly installed to an external device directly. 
