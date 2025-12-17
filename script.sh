#!/bin/bash
echo "Getting the information about available disks in the instance"
ALLDISK=$(lsblk | grep -w disk | wc -l)
echo "counting total number disks in that the user attached extrenally"
MYDISK=$(expr $ALLDISK - 1)
echo $MYDISK
echo "Getting the names of the disks that are attached by user"
NEWDISK=$(lsblk | grep -w disk | tail -$MYDISK | cut -d ' ' -f1)
echo $NEWDISK
for DISK in $NEWDISK; do
    df -h | grep -i $DISK
    if [ $? -eq 0 ]; then
        echo "Mount exists"
    else
        fdisk /dev/$DISK <<EOF
n
p



w
EOF
        mkdir /${DISK}1
        mkfs.ext4 /dev/${DISK}1
        mount /dev/${DISK}1 /${DISK}1
    fi
done
