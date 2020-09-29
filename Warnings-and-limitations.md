
## Warning
Building the platforms comes in with the third of available threads as a default.   
If resources are strained, rerun with N cores by adding `ncpus=N`
to commandline.    
The `ncpus` number of jobs is used to implement the portage `CFLAGS`
parameter in **make.conf**, so that the building process is in line with ressources granted to
the virtual machine. User should review this parameter later on according to
the characteristics of the target platform.    
  
## Limitations

Currently video card support is limited to Intel and Nvidia.
Internationalization is restricted to English and French.
Gnome is not supported, nor other Gentoo profiles.
Wifi is not completely configured.

## Licence

This software is licenced under the terms of the [GNU
GPLv3](https://www.gnu.org/licenses/gpl-3.0.html).
