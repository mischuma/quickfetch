#!/bin/bash

#color for display
GREEN='\033[0;32m'
NOCOLOR="\033[0m"
RED='\033[0;31m'

##displays hostname
HOSTNAME=$(hostname)

##checks output of uname and prints the OS
UNAME=$(uname)

#gets distro from lsb_release
DISTRO=$(lsb_release -d | awk '{print $2}')

##displays system runtime
RUNTIME=$(uptime -p)

##displays kernel version
KERNELVER=$(uname -r)

##gets cpu model from /proc/cpuinfo
CPU_MODEL=$(grep "model name" /proc/cpuinfo | head -1 | cut -d ':' -f2)

##gets socket information from lscpu
SOCKETS=$(lscpu | grep 'Socket(s):' | awk '{print $2}')

##gets cores per socket from lscpu
CORES=$(lscpu | grep 'Core(s) per socket:' | awk '{print $4}')

##gets gpu model from lspci
GPU_MODEL=$(lspci | grep VGA | cut -d ':' -f3)

MEM_USE=$(free -m | awk 'NR==2{printf "%s/%sMB (%.2f%%)\n", $3,$2,$3*100/$2}')

DISK_USE=$(df -h | awk '$NF=="/"{printf "%d/%dGB (%s)\n", $3,$2,$5}')

##display ip info
IP_INT=$(ip -brief a | awk '!/^[0-9]*: ?lo|link\/ether/ {printf "%-20s %-10s %s\n", $1, $2, $3}')

##gets the 5 most recent errors from journalctl
ERROR_LOG=$(journalctl -q| grep "Error" | tail -5)

    echo -e "${GREEN}System Information${NOCOLOR}"
    echo "hostname: $HOSTNAME"
    echo "OS: $UNAME"
    echo "distro: $DISTRO"
    echo "runtime: $RUNTIME"
    echo "kernel: $KERNELVER"
    echo -e "${GREEN}CPU INFO${NOCOLOR}"
    echo "cpu model: $CPU_MODEL"
    echo "socket(s): $SOCKETS"
    echo "core(s) per socket: $CORES"
    echo -e "${GREEN}GPU${NOCOLOR}"
    echo "gpu model: $GPU_MODEL"
    echo -e "${GREEN}Memory${NOCOLOR}"
    echo "$MEM_USE"
    echo -e "${GREEN}Disk Usage${NOCOLOR}"
    echo "$DISK_USE"
    echo -e "${GREEN}IP interfaces${NOCOLOR}"
    echo "$IP_INT"
    echo -e "${RED}Errors:${NOCOLOR}"
    echo "$ERROR_LOG"
