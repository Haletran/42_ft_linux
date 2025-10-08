# 42_ft_linux
 Build a basic, but functional, linux distribution using LFS book

## REQUIREMENTS

- [ ] Use a kernel version >= 4.x. Stable or not, as long as it’s a => 4.x version
- [ ] Kernel sources must be in /usr/src/kernel-$(version)
- [ ] 3 differents partitions or more (root, /boot and a swap partition)
- [ ] Implement a kernel_module loader, like udev.
- [ ] The kernel version must contain your student login : `kernel 4.1.2-<student_login>`
- [ ] The distribution hostname must be your student login
- [ ] 32 or 64-bit system
- [ ] Use central management and configuration, like SysV or SystemD
- [ ] Boot with a bootloader, like LILO or GRUB.
- [ ] Your kernel binary located in /boot must be named like this: `vmlinuz-<linux_version>-<student_login>`
- [ ] Install the following packages:

## Steps


```sh

sudo su # connect as root 

cd /vagrant # access the shared folder

bash src/check_requirements
# If bash is not pointing to sh : `ln -sf /bin/bash /bin/sh`
# Or if you are missing a package, install it

# Install build essentials for later
apt-get install build-essential

cfdisk /dev/sdb




```

[lfs book](https://fr.linuxfromscratch.org/view/lfs-systemd-stable/index.html)

