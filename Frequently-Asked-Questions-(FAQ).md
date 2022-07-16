* [Can MKG be run with standard user privileges?](#can-mkg-be-run-with-standard-user-privileges)   
* [I'm using the default third-party workflows and my command line options do not seem to be taken into account!](#im-using-the-default-third-party-workflows-and-my-command-line-options-do-not-seem-to-be-taken-into-account)
* [On which platforms does MKG work?](#on-which-platforms-does-mkg-work)    
* [Do you support server versions? Gnome desktops? ~amd64 branches? other profiles?](#do-you-support-server-versions-gnome-desktops-amd64-branches-other-profiles)   
* [How to create a bootable ISO to install Gentoo to main PC disk?](#how-to-create-a-bootable-iso-to-install-gentoo-to-main-pc-disk)
* [How to get some help?](#how-to-get-some-help)
* [Are you advocating an "Install and forget" approach?](#are-you-advocating-an-install-and-forget-approach)
* [So what kind of support should I expect?](#so-what-kind-of-support-should-i-expect)
* [What is the difference between MKG and Ubuntu or Fedora installers?](#what-is-the-difference-between-mkg-and-ubuntu-or-fedora-installers)
* [How much time does it take to build Gentoo?](#how-much-time-does-it-take-to-build-gentoo)
* [Waow, 22 hours is a lot of time: can I somehow be kept informed of job completion?](#waow-22-hours-is-a-lot-of-time-can-i-somehow-be-kept-informed-of-job-completion)
* [Can you run MKG detached in the background and be warned of completion?](#can-you-run-mkg-detached-in-the-background-and-be-warned-of-completion)
* [Pending completion, how can I monitor if all goes well?](#pending-completion-how-can-i-monitor-if-all-goes-well)
* [After completion, how can I check if all went well?](#after-completion-how-can-i-check-if-all-went-well)
* [How much CPU power will I need?](#how-much-cpu-power-will-i-need)
* [How much RAM and disk space will I need?](#how-much-ram-and-disk-space-will-i-need)
* [Building Gentoo sometimes runs into failures: will mkg complete its build?](#building-gentoo-sometimes-runs-into-failures-will-mkg-complete-its-build)
* [Do you provide pre-built Gentoo ISO installers?](#do-you-provide-pre-built-gentoo-iso-installers)
* [What is the difference between a minimal build and a full build?](#whats-is-the-difference-between-a-minimal-build-and-a-full-build)
* [How to create an install medium?](#how-to-create-an-install-medium)
* [My build failed but I fixed the issue and my VDI disk was created: how can I proceed?](#my-build-failed-but-i-fixed-the-issue-and-my-vdi-disk-was-created-how-can-i-proceed)
* [I have limited CPU power: what can I do?](#i-have-limited-cpu-power-what-can-i-do)
* [What dependencies should be installed?](#what-dependencies-should-be-installed)
* [Is mkg safe for my platform?](#is-mkg-safe-for-my-platform)
* [How can I be sure the released binary distributions are safe?](#how-can-i-be-sure-the-released-binary-distributions-are-safe)
* [Can I use workflows to build Gentoo using MKG?](#can-i-use-workflows-to-build-gentoo-using-mkg)
* [Are there other cloud computing options compatible with MKG?](#are-there-other-cloud-computing-options-compatible-with-mkg)   
* [How many MKG jobs can be run on a given computer?](#how-many-mkg-jobs-can-be-run-on-a-given-computer)
  
### Can MKG be run with standard user privileges?

MKG can be run with standard user privileges (denoted as `$`), unless test mode is used, or an operating system is directly installed on a block device, or the default third-party [**clonezilla_with_virtualbox** workflow](https://github.com/fabnicol/clonezilla_with_virtualbox) is not used (`use_clonezilla_workflow=false`). In these cases, we use the standard denotation `#`.   
More specifically, you can run MKG with standard user privileges if you do not use the following options:

+ `burn` (in some rare, hardware-specific cases)  
+ `build_virtualbox`   
+ `from_device`
+ `hot_install`
+ `test_emerge`
+ `use_bsdtar=false`
+ `use_clonezilla_workflow=false`
+ `use_mkg_workflow=false`  
  
### I'm using the default third-party workflows and my command line options do not seem to be taken into account!
  
Unless `use_mkg_workflow=false` is specified on command line, presets are used by the Github Actions workflow that creates the VirtualBox live CD used in the build. The following options are therefore deactivated in this case, at least for the part of the execution that takes place within the VirtualBox machines:   

`bios, cflags, clonezilla_install, debug_mode, elist, emirrors, 
kernel_config, minimal, minimal_size, ncpus, nonroot_user, passwd,
processor, rootpasswd, stage3, vm_keyboard, vm_language`
    
### On which platforms does MKG work?

`mkg` has been developed under GNU/Linux.   
It should run on all GNU/Linux platforms with appropriate installation of
dependencies.   
It should be portable to the BSD family of *nix platforms (including MacOs) with
some amendments. A port should use GNU versions of common tools like `sed` and
`grep` for example and so relink such tools.    

### Do you support server versions? Gnome desktops? ~amd64 branches? other profiles?

This is a desktop distribution for the stable branch (with a few ~amd64 packages).   
MKG currently supports Plasma and Gnome: checkout the appropriate branch.  
For hardened profiles you should use `stage3_tag=hardened` on command line, from the git branch corresponding to the desktop of choice (master for Plasma or gnome for Gnome). 
OpenRC is the default init system. Use `stage3_tag=systemd` for (non-hardened) systemd. 
Hardened profiles are OpenRC-only (there is no systemd hardened profile available on Gentoo).  
   
### How to create a bootable ISO to install Gentoo to main PC disk?

Simply run:

`# ./mkg`  
      
to create **gentoo.iso**, or add the (relative or absolute) filename to command line.   
You will need a working internet connection and a handful of dependencies (see below), which it is your responsibility to install.  

### How to get some help?

One of:

+ `# ./mkg help`  (console output)
   
+ `# ./mkg help=md | pandoc - | /usr/local/bin/bcat`  (html output, using `pandoc` and the Ruby gem `bcat`)   
   
+ `# ./mkg help=md | pandoc -V margin-right=1cm -o help.pdf && okular help.pdf`  (pdf output, using `pandoc` and `okular`, replace with your pdf reader of choice)   
         
+  This Wiki, which documents the stable version. For git repository developments, prefer the above three ways, as they use the software help itself.    
   
+  For a full list of software options check text file [**options**](https://github.com/fabnicol/mkg/blob/master/options) at the root of the git repository, with added details on option types.
   
+  For a detailed documentation of the API check the Doxygen documentation in [HTML format](https://github.com/fabnicol/mkg/blob/master/doc/html) or [PDF format](https://github.com/fabnicol/mkg/blob/master/doc/latex/refman.pdf).  

### Are you advocating an "Install and forget" approach?

Not in the least. This is a user-contributed bootstrapping tool that is there in the hope that it will be useful at least to some users, be they experienced or not. Inexperienced users are welcome to use the tool if it gives them a taste of Gentoo freedom, but they should be aware that:   
   
+ not all graphic cards can be supported,    
+ only a limited set of desktops will ever be (currently only plasma),   
+ it is their responsibility to tweak the kernel to their needs.   

Users who need further help on how to install further packages or capabilities, or e.g. portage dependency conflicts, should first and foremost consult [the Gentoo installation manual](https://wiki.gentoo.org/wiki/Handbook:AMD64) then, if they do not find their way out, browse [the Gentoo forums](https://forums.gentoo.org/) and possibly request some (**non**-MKG related) help there. 

### So what kind of support should I expect?

Support will be restricted to MKG itself, if the targets do not build or install for the supported platforms and amd64 desktop profiles. 

### What is the difference between MKG and Ubuntu or Fedora installers?     

MKG is more of a bootstrapping (or a recovery) tool than a fully-fledged installer, for the most common user platform (Intel x86_64, Haswell+). For other profiles, you are on your own.    
Further, numerous parameters are set to common international C-locale values, with the one exception of the language and keyboard layout (parameters `vm_keyboard` and `vm_language`). 
To fine-tune locales, time zone, wifi and networks, and non-Intel graphic support, please follow [the Gentoo installation manual](https://wiki.gentoo.org/wiki/Handbook:AMD64).   
This approach makes it possible to strike a balance between the need for a quick recovery tool and user freedom and experience building.   
Also, it has one concrete and solid advantage: speed. Using a high-transfer speed USB stick as an installation medium, to an SSD main disk, installation completes in about 3 minutes on my Core-i7 laptop. And unattended. This is time saved by an order of magnitude compared to Ubiquity/Anaconda installers.   
    
### How much time does it take to build Gentoo?

It obviously depends on your hardware. A full platform builds in 15 to
22 hours on my Core-i7 (Haswell) x86_64 platform.   
On my new AMD Ryzen-9 5950X platform with `ncpus=12`, this falls down to barely 6 hours (full Gnome desktop).   
You should not shut down or hibernate your platform in the meantime.  

### Waow, 22 hours is a lot of time: can I somehow be kept informed of job completion?  

Yes, you can: just add, for example:

`# (...) email=john.smith@emailprovider.domain email_passwd="my_password"`  

to your command line.   
You will have to authorize so-called 'insecure' software with some providers like gmail.   
Password is not encrypted. However, `curl`, the software used to send mail, is reasonably secure, provided that the message is sent:   
   
+ from a private computer to its owner,    
+ without connecting to a public network.  
   

### Can you run MKG detached in the background and be warned of completion?

In GUI-less mode you can run MKG in the background detached from your console.   
Just run:   

`# nohup [your MKG command line] gui=false &`   

Currently you can only be warned using the email procedure indicated above.    

### Pending completion, how can I monitor if all goes well?

Before starting you should first clean up your logs and restart `sysklogd`. Under Gentoo with `open-rc`:    
    
`# rc-service sysklogd stop`   
`# [backup selected /var/log/syslog* files and clean up]`    
`# rc-service sysklogd start`   
   
You should also make sure that your `syslog` is not rotated too often: check your **syslog.conf**
parameters and (if installed) `logrotate` configuration (see the [Gentoo manual](https://wiki.gentoo.org/wiki/Logrotate)).   
If you rotate daily, it is better-advised to switch to weekly; otherwise your plots might be pruned in the middle of the building process (see below). 
    
If your syslog has already rotated, usually there will be backups under /var/log. Decompress these backups:

`# gunzip /var/log/syslog*gz`   
   
and, in what follows, replace `/var/log/syslog`  with `/var/log/syslog* | sort -g`.  

A simple monitoring function can be defined in your **~/.bashrc** as follows:

    alias mong="tail -f -n10000 /var/log/syslog | grep -E  '\[[A-Z]{3}\]'"     

Source your **~/.bashrc** then call `mong` from time to time or in a monitoring console.   

Below is an alternative monitoring method (there are many others around):

`$ cat /var/log/syslog | logtool -o csv | emacs --insert <(cat)`   

You will need `syslogd` and `logtool`. Then in Emacs, I use `csv-mode` + `csv-align-mode`.   
You can switch CSV columns with a TAB stroke and filter using Occur.    
I usually check [...] tags first:   

`M-s o RET  \[[A-Z]\{3\}\]`      

These are special MKG tags.   
Vim users will probably prefer opening `/var/log/syslog` in vim and, within it, strike:  

`/\[...\]`   
    
Alternatively you can view `/var/log/syslog` in a web browser:

`$ cat /var/log/syslog | grep -E \[[A-Z]{3}\] | logtool -o html | bcat`     

You will need the Ruby gem `bcat`for this. If you'd rather not use it, dump to a temporary file:   

`$ cat /var/log/syslog | grep -E \[[A-Z]{3}\] | logtool -o html > tmp.html 2>&1 && (your-browser) tmp.html && rm -f tmp.html`   
 
Unless you want to check environment events that may have affected the job, 
the above monitoring methods are about useless if you ran the job using `nohup`.  
In this case, just display the `nohup.out` file in the `mkg` root directory.     
A nice way of processing the log data is to plot the VDI disk size as follows:   

`$ cat /var/log/syslog | awk '/\[[A-Z]{3}\]/ {print $11}' \`    
`   | grep '[0-9,]G' | sed 's/G//g' | tail -n 180 > tab \`    
`   && Rscript -e 'X11();plot(scan("tab", dec=","), type="l");Sys.sleep(30)'; \`    
`   rm -f tab`  

You will need `awk` and `R` for this. For non-Latin locales, the decimal separator has to be changed into a dot as below:    

`$ cat /var/log/syslog | awk '/\[[A-Z]{3}\]/ {print $11}' \`     
`    | grep '[0-9.]G' | sed 's/G//g' | tail -n 180 > tab \`    
`    && Rscript -e 'X11();plot(scan("tab"), type="l");Sys.sleep(30)'; \`       
`    rm -f tab`   
    
If using `nohup`, replace `/var/log/syslog` with `nohup.out`. 
Change 180 into the number of minutes of monitoring you want to plot.    
Below is the output of this (long) one-liner: 
<p align="center">    
<img src="https://github.com/fabnicol/mkg/blob/master/monitoring.png" alt="monitoring" width="30%"/>
</p>

The lower part of the S-curve will be shorter with higher-end processors. Below is the curve obtained on an AWS EC2 c5.metal instance with 15 cores and 30GB of RAM:

<p align="center">    
<img src="https://github.com/fabnicol/mkg/blob/master/monitoring2.jpg" alt="monitoring2" width="30%"/>
</p>

MKG offers a quicker alternative to plotting disk size with the above commands, if GNUPlot is installed on your computer:    

`# [your MKG command line] plot`    

The plot may be customized for color, position, periodicity, display time and time span.   
See command line help for details.   
    
Hazards and failures can often be graphically detected this way.   

### After completion, how can I check if all went well?  

After completion, you may run:  

`# ./mkg share_root=r vm=[name of your VM, without vdi]`   
`# cd /vdi && grep "Virtual Gentoo build exited with code" log && cd -`   
`# ./mkg disconnect`  
  
Or, more automatically:   
`# ./mkg vm=[name of your VM, without vdi] exitcode no_run`   

Alternatively, you may add `exitcode` to your command line before you run it.    
There will be a message, towards the end of the tagged log, like:    

`[MSG] Virtual Gentoo build exited with code: 0`   
or another exit value if an issue occurred. See table of exit values in [section 3](3.-Command-line-options) of this Wiki (bottom).

### How much CPU power will I need?

Building can be performed with single-core, older-generation Intel x86-64 processors.
Should you wish to use higher-end cloud computing platforms, bare in mind that this option may 
be neither cost-efficient nor computationally optimal.
Computing time does not go down linearly with the number of cores. This is notably caused by the numerous
bash script configuring steps that come in between compilation phases. Also, smaller software with a limited number of source code file will not use all available cores. 
Parallelism is mostly put to good use when building the kernel or larger software like gcc, clang, libreoffice or webkits.
The graph below shows this quite well. It has been obtained while building 6 Gentoo desktops (3 Gnome and 3 Plasma each), as parallel jobs, using 90 virtual cores on an AWS EC2 c5.metal instance (196 GB of RAM). Only for short periods is the power of the platform fully utilized:

<p align="center">    
<img src="https://github.com/fabnicol/mkg/blob/master/monitoring3.png" alt="monitoring3" width="60%"/>
</p>

Compare this with a single job on a 2-core, 30GB virtual VM.Standard2.2 instance on Oracle cloud (free trial package):

<p align="center">    
<img src="https://github.com/fabnicol/mkg/blob/master/monitoring4.png" alt="monitoring4" width="60%"/>
</p>

Although the latter job took much longer to complete, balanced CPU utilization was on average much higher.   
The bottom line is that it may be overall a better option to use clusters of machines with 2 to 4 cores each than higher-end multicore instances.

### How much RAM and disk space will I need?

Building Gentoo comes at a price: you will need a minimum of 7GB of available
RAM  and 55 GB of free disk space (twice this amount if you directly install to
a  device using the safe-and-slow option `cloning_mode=with-raw-buffer`).   

### Building Gentoo sometimes runs into failures: will `mkg` complete its build?

`mkg` is routinely tested and comes with a `minimal` option that builds a lighter
version of Gentoo, which may help if a recent ebuild tree breaks something in
the full build.  
In case of a build failure, please file a Github issue.   
Please check the [Debugging reports Wiki page](https://github.com/fabnicol/mkg/wiki/5.-Debugging-reports)    

### Do you provide pre-built Gentoo ISO installers?

ISO installers will be provided in the **Release** section of this Github
site.  
Currently, builds are restricted to the x86-64 platform.  

### What is the difference between a `minimal` build and a full build?

Using `minimal minimal_size` on command line you will cut down on installed software and remove the kernel sources (which should be reinstalled later on) to create a more compact installer.     
A full build adds in the following packages and their dependencies:    
  
+ System: 
  dev-vcs/git
  logger  (
+ Data science and editors:   
  `dev-lang/R`   
  `app-editors/emacs`   
  `app-editors/vim`   
+ Qt:   
  `qtwebengine`  
  `qtpositioning`  
  `qtopengl`   
+ Office  
  `app-office/libreoffice`  
+ PDF creation  
  `=dev-texlive/texlive-latex-2020`  
  `texlive`  

In addition, a set of commonly-used R libraries are installed out-of-the-box   
(notably `data.table`, `ggplot2`, `rmarkdown`, `dplyr`, `devtools`,`bit64` and their dependencies).   
      
### How to create an install medium?

+ directly install Gentoo to my high-transfer rate USB stick or external disk?

`# ./mkg hot_install ext_device=sdX`    

where /dev/sdX is your external device (check `fdisk -l` or `blkid` to make
sure). 

+ create a Gentoo ISO recovery medium out of my existing Gentoo platform?

You should not be running the platform (so-called *hot backups* are not
supported). Supposing your Gentoo platform to be backed up is under **/dev/sdX**,
enter:

`# ./mkg from_device ext_device=sdX gentoo.iso`  

This will create an iso file named `gentoo.iso` which can automatically reinstall
your Gentoo OS onto a target PC. 
Important note: the target partition **will always be /dev/sda**. Withdraw other 
disks from the target computer either using BIOS or (preferably) physically.     
Always back up before installing a new OS!   

+ Burn my ISO installer to disk?

Use your favorite disk-burning tool or, if you have installed cdrecord (from cdrtools), just run:

`# ./mkg from_iso gentoo.iso burn`   

+ ... and simultaneously create a USB-stick recovery medium?

Run, if your USB stick has been mounted to `path`:

`# ./mkg from_iso gentoo.iso burn device_installer ext_device=path`     
   
Instead of `path` you can use the device KNAME (say `sdd` for example) or the device VENDOR (like `SanDisk` or `Kingston`).    

+ What if several disk burners are installed?   
   
If your computer has several optical disk burners, run:

`# cdrecord -scanbus`

then select the SCSI address x,0,0 of choice int the output of this command and run for example:    

`# ./mkg from_iso gentoo.iso burn scsi_address=6,0,0 device_installer ext_device=SanDisk`     

### My build failed but I fixed the issue and my VDI disk was created: how can I proceed?   

+ to create an ISO installer?  

Just run:

`# ./mkg from_vm vm=Gentoo gentoo.iso`   

with your VM name (*without* .vdi) instead of `Gentoo`    
   
+ to create a USB-stick installer?   

First check the output of `fdisk -l` to identify the device of choice, say `sdX`. Then run:   

`# ./mkg from_vm vm=Gentoo device_installer ext_device=sdX`  

with your VM name (*without* .vdi) instead of `Gentoo`    
   
### I have limited CPU power: what can I do?

You can still use `mkg`, provided that you have enough RAM. To keep allocated
resources low, add the following to your command line (you may adjust parameters
depending on your needs):   

`# (...) ncpus=1 cpuexecutioncap=50`   

This will force `mkg` to run on just 50% of one processor core.  

### What dependencies should be installed?   

You can run `mkg` and wait for it to complain about missing dependencies in the
first stages of the run.
If you prefer to avoid any dependency issue, you should check that your platform
has a GNU version of the following tools:  

+ `bash` (any recent version)
+ `curl`
+ `dos2unix`    
+ `findmnt`
+ `grep`
+ `lsblk`
+ `md5sum` 
+ `mkisofs` (from cdrtools)
+ `mksquashfs` with xz-compression support (`USE=lzma` on Gentoo)
+ `mountpoint`
+ `rsync`
+ `sed`
+ `sha512sum`  
+ `uuid`  or `uuidgen` (build tarball in repository if a system version is not unavailable)
+ `tar` 
+ `VBoxManage` (from virtualbox)
+ `xz`   

and optionally:   

+  checksum tools: `sha1sum`, `sh256sum`, `sha512sum` **and** `b2sum` (BLAKE2b sum), if an ISO installer is to be generated.  
+ `bsdtar` (same case, by default, unless `use_bsdtar=false`. This executable is packed with `libarchive`)   
+ `xorriso` (same case)
+ `cdrecord` (from cdrtools, to burn a disk)    
+ `docker` and optionally `x11docker` (if running MKG within a container) 
+ `guestfish` (to directly install Gentoo to a device without creating an installer)  
+ `qemu` (for debugging by mounting the virtual disk to shared directory)   
+ `at` (same case)   
+ `gnuplot` (top monitor building)   

To back up an existing partition into a Gentoo ISO installer, it is preferable
to have the CloneZilla suite (`ocs-sr` and `drbl` notably) previously
installed on the platform. Otherwise `mkg` will try its best but this may fail
more easily.   

### Is `mkg` safe for my platform?

`mkg` builds a Gentoo image using a VirtualBox VM. So most of the potential
hazards are encapsulated within a virtual disk away from your OS system files.
However care should be taken when installing Gentoo to a device. Check that
your device is free or may be overwritten without loss. It is a common user
responsibility to check this. `mkg` will request two confirmations in a
row. You have been warned.  

### How can I be sure the released binary distributions are safe?

If you are targeting maximal security, please allow for one day's processing 
and build from source by running `./mkg`.   
Otherwise, builds are released with published checksums. Please verify these 
checksums before installing your distribution:   
  
`$ md5sum [b2sum|sha256sum] *.iso`             
  
Guaranteeing 100 % security of released binaries is [an almost impossible objective](https://lwn.net/Articles/555761/)
but there are reasonable ways for you to obtain independent assurance that the releases are clean:  
  
+ by testing select critical system packages [using Gitian](https://gitian.org/).   
+ by rebuilding your core GNU applications (e.g. `gcc`, `binutils`, `coreutils`, `glibc`) from GNU source code.
+ by rebuilding your platform from Gentoo sources: this is quicker than running MKG directly and offers a reasonable security middle ground:  

`# qlist -I > packagelist`   
  
[check and possibly adjust your `packagelist` file at your own risk]   
    
`# emerge -e $(cat packagelist)`   
    
This will completely rebuild your platform from scratch.   
You make take advantage of this step to fine-tune /etc/portage/make.conf.  
Notably, you may want to increase the MAKEOPTS value and adjust L10N, VIDEO_CARDS and USE values.  

### Can I use workflows to build Gentoo using MKG?

On Github, only partially as of March 2021, as nested virtualization is not supported by this platform.     
However this is possible using Travis CI or Amazon EC2 (C5 bare metal instance). With 90 vCPUs and 180 GB split into 6 paralell jobs, a c5.metal instance takes 13 hours to complete 3 full plasma and 3 gnome desktops (with different `cflags` settings for each).      
    
It is nevertheless possible to use *Github Actions* workflows to test whether there are no portage tree conflicts, considering the list of packages to be installed (file **ebuilds.list.complete** or **ebuilds.list.minimal**), and the USE and ACCEPT_KEYWORDS settings in files **ebuilds.list.use** and **ebuilds.list.accept_keywords**. Consult the [Testing and Debugging wiki page](https://github.com/fabnicol/mkg/wiki/5.-Testing-and-Debugging) for further details.      
      
As of March 2021, MKG has been leveraging the power (and safety) of Github Actions by delegating part of its build process to
the companion project [clonezilla_with_virtualbox](https://github.com/fabnicol/clonezilla_with_virtualbox). The ISO created by *Github Actions* is automatically released under a tag in the Release section of this project. MKG downloads this automatic, third-party release in the course of building the VM that converts the virtual disk into a CloneZilla image. This default behavior can be disabled by adding `use_clonezilla_workflow=false` to command line.      
     
A similar procedure also applies to the minimal Gentoo install ISO. MKG scripts and the stage3 archive are added within its squashfs filesystem by the *Github Actions* workflow of the MKG Github site. An ISO file labelled **downloaded.iso** is automatically released
by the workflow. It will be downloaded from the MKG Github release section automatically. To disable this behavior you can add `use_mkg_workflow=false` to command line.    
 
The use of *Github Actions* workflows, although partial, positively contributes to safety, convenience and speed. It also makes it possible for the user to run MKG in its *virtual instantiation* only. In this usage, MKG does not run on your platform but only within a virtual machine over which you keep full control.   

This way of running MKG requests more input from the user but avoids all but potential security issues. Artifacts that are to be used are exclusively built by automated Github Actions workflows on a regular basis from GPG-signed commits in Github projects **mkg** and **clonezilla_with_virtualbox**. User input is limited to creating one (or two) VirtualBox machines, setting their parameters and firing them. Please consult the comments and installation advice in the [master Release section](https://github.com/fabnicol/mkg/releases/tag/master) for Plasma desktops and the [gnome Release section](https://github.com/fabnicol/mkg/releases/tag/gnome) for Gnome desktops.
         
### Are there other cloud computing options compatible with MKG?
    
Free cloud computing alternatives are offered by [Oracle cloud](https://www.oracle.com/cloud/) and successful builds have been obtained this way. You will need either a bare metal or a 2.2 instance of the following minimal characteristics (in the free trial package):   
  
> Image:   
Canonical-Ubuntu-20.04-2021.02.15-0   
Launch Mode:   
 NATIVE   
(...)
Shape Configuration   
Shape:   
 VM.Standard2.2   
OCPU Count:   
 2   
Network Bandwidth (Gbps):   
 2   
Memory (GB):   
 30   
Local Disk:   
 Block Storage Only     
(...)   
Firmware:   
 UEFI_64   
   
Also specify about 80 to 100 GB of boot disk.  
Successful builds used an Ubuntu 20.04 image with the following preliminary upgrade:    
     
`# apt update && apt upgrade`   
`# apt install uuid libguestfs-tools squashfs-tools curl mkisofs \`    
`      cdrecord util-linux xorriso xz-utils virtualbox virtualbox-ext-pack`      
    
Once the instance has been created and the platform software installed, run an MKG job with adjusted value for `ncpus`. Currently the number of virtual CPUs allowed in the free package is 2 for bare metal instances, so specify on command line:    
    
`# ./mkg (...) ncpus=2 cflags=\'[-O2,-march=core2]\'`   

Adjust the `march` parameter to your processor characteristics (*note the list format*). Do **not** use `native` as this would tune the build to your provider's processor.    
This job takes about 6 days to complete a full plasma desktop.  

### How many MKG jobs can be run on a given computer?

Each MKG job will request at least as many CPUs as specified. By default the third of core threads are reserved for each MKG job.  Otherwise, if this option is set on command line, the job will be allowed `ncpus` cores. Depending on your processor, these *cores* may actually be *threads* rather than physical cores. You may check this by comparing the number of physical cores with the output of `nproc --all`. 

Experiments show that unexpected crashes that cannot be explained except for VirtualBox or OS-related reasons do happen more frequently when the value of `ncpus` is at least equal to the number of *physical* cores (not *threads*) minus 2. For example, with a 16-core AMD Ryzen 9 5950X, which runs 32 *theads*, the safe value of `ncpus` is lower then 14. If at least one physical core is not put aside (i.e. if `ncpus` is equal to the number of physical cores), the run is almost certainly bound to crash after a while, possibly hours. If `ncpus` is higher than the number of physical cores, the run will crash early and VirtualBox will complain in logs.  
    
Supposing for example the target environment runs 6 cores allowing 12 threads, you may run 1 standard default MKG job (4 cores) and 2 default container-based jobs (1 core each). Beyond this limit, nested VirtualBox processes, after some running time, have been experienced to crash for want of available CPUs.    
   
A way to circumvent this limit is to throttle CPU power allowed to each job by creating pods in a local [Minikube](https://minikube.sigs.k8s.io/docs/) cluster. Each pod workload will have its workload tuned and balanced according to [memory and CPU caps](https://cloud.google.com/blog/products/containers-kubernetes/kubernetes-best-practices-resource-requests-and-limits) set on startup. Using Docker images and firing up k8s using the [Docker](https://minikube.sigs.k8s.io/docs/drivers/docker/) (or the bare metal) driver is then the better option, as [this will avoid adding an extra k8s-specific vitualization layer](https://minikube.sigs.k8s.io/docs/tutorials/continuous_integration/) on top of VirtualBox machines running within Docker containers.   
