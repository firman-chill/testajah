#!/bin/bash
set -e

timedatectl set-ntp true

pacstrap -K /mnt base bases-devel linux-zen linux-zen-headers linux-firmware linux-firmware-other alsa-firmware sof-firmware intel-ucode dosfstools exfatprogs f2fs-tools e2fsprogs jfsutils mtd-utils nilfs-utils ntfs-3g udftools xfsprogs networksmanager nano vim 
genfstab -U /mnt >> /mnt/etc/fstab