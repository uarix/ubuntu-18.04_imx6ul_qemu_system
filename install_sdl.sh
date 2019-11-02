#!/bin/bash
workdir=$(dirname $0);

tar -xvf $workdir/imx6ul-system-image/rootfs.tar.gz -C $workdir/imx6ul-system-image

sudo dpkg -i ubuntu-18.04_sdl-package/*.deb
