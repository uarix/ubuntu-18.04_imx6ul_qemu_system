#!/bin/bash

workdir=$(dirname $0);

	$workdir/qemu-system-arm/bin/qemu-system-arm -M mcimx6ul-evk    -m 512M -kernel $workdir/imx6ul-system-image/zImage \
		-dtb $workdir/imx6ul-system-image/100ask_imx6ul_qemu.dtb  \
 -nographic -serial mon:stdio \
 -drive  file=$workdir/imx6ul-system-image/rootfs.img,format=raw,id=mysdcard -device sd-card,drive=mysdcard \
 -append "console=ttymxc0,115200 rootfstype=ext4 root=/dev/mmcblk1  rw rootwait init=/sbin/init  loglevel=8" \
 -nic user 

