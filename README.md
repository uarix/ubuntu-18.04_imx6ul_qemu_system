#各个文件以及目录作用介绍(部分重要内容介绍)
```
ubuntu-18.04_imx6ul_qemu_system     // ubuntu-16.04环境下运行qemu imx6ul需要的所有文件夹
    ├── imx6ul-system-image         // 镜像文件
    │   ├── 100ask_imx6ul_qemu.dtb  // 设备树文件
    │   ├── zImage                  // 内核镜像文件          
    │   └── rootfs.img              // 文件系统镜像文件
    ├── qemu-imx6ul-gui.sh          // 显示GUI的运行脚本，支持 100ask(百问网虚拟板子), fire(野火), atk(正点原子) 三家板子
    ├── qemu-imx6ul-nogui.sh        // 不显示GUI的运行脚本 
    ├── qemu-system-arm             // qemu模拟器软件
    │   ├── bin                     // bin文件
    │   └── etc                     // 板子图片及生成的逻辑分析仪文件
    ├── README.en                   // 英文版使用介绍    
    ├── README.zh                   // 中文版使用介绍    
    ├── install_sdl.sh              // sdl软件包一键安装脚本。
    └── ubuntu-18.04_sdl-package    // sdl依赖包
```
#如何使用
> 下载安装包后,上传到虚拟机系统，使用如下命令进行解压缩

```tar -xvf weidongshan-ubuntu-18.04_imx6ul_qemu_system-release.tgz ```
让后进入<code>ubuntu-16.04_imx6ul_qemu_system</code>目录执行如下操作


1.首次运行需要安装SDL环境以及解压文件系统镜像:<br>
- 使用脚本自动解压安装<br>
```$ ./install_sdl.sh ``` // 提示输入用户密码，等待安装完成 


2.运行带GUI的imx6ul模拟器<br>
- 2.1 模拟百问网imx6ul-qemu开发板:<br>
```$ ./qemu-imx6ul-gui.sh ```

- 2.2 模拟野火imx6ul-pro开发板:<br>
```$ ./qemu-imx6ul-gui.sh fire```

- 2.3 模拟正点原子imx6ul-alpha开发板:<br>
```$ ./qemu-imx6ul-gui.sh atk```

3.运行不带GUI的imx6ul模拟器<br>
```$ ./qemu-imx6ul-nogui.sh```


4.如何退出qemu模拟器<br>
在终端下按住**Ctrl**和**A**键的同时按**C**
即进入 ```qemu monitor ```模式，
再输入 **q**命令即可退出QEMU

5.如何退出qemu的GUI窗口<br>
```Ctrl + Alt + G```






