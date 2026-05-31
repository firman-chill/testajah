#!/bin/bash
set -e


ln -sf /usr/share/zoneinfo/Asia/Jakarta /etc/localtime
hwclock --systohc
echo "en_US.UTF-8 UTF-8" >> /etc/locale.gen
locale-gen
echo "LANG=en_US.UTF-8" > /etc/locale.conf
echo "firman-desktop" > /etc/hostname


pacman -Syy --noconfirm grub efibootmgr
grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id="Arch Risu"
grub-mkconfig -o /boot/grub/grub.cfg

mkinitcpio -P

pacman -Syy sddm plasma plasma-meta kde-applications kde-applications-meta xorg xorg-apps xorg-server xorg-wayland util-linux firefox
systemctl enable NetworkManager
systemctl enable sddm
