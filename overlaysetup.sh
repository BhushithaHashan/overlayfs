#!/bin/bash
LOWERDIR=./overlay_lab/lower
UPPERDIR=./overlay_lab/upper
WORKDIR=./overlay_lab/work
MERGE=./overlay_lab/merge
echo "Cleaning up old mounts..."
sudo umount $MERGE 2>/dev/null
rm -rf ./overlay_lab/{lower,upper,work,merge}
mkdir -p ./overlay_lab/{lower,upper,work,merge}
touch ./overlay_lab/lower/{os_config,appcode,readme}
echo "VERSION 1.0" | tee ./overlay_lab/lower/{os_config,appcode,readme}
##rm  ./overlay_lab/upper/{python,git}
touch ./overlay_lab/upper/{python,git}
echo "python version 3.0" > ./overlay_lab/upper/python
sudo mount -t overlay overlaymnt -o \
lowerdir=$LOWERDIR,upperdir=$UPPERDIR,workdir=$WORKDIR $MERGE
echo "Success! Look in $MERGE to see the combined view."
ls $MERGE
rm $MERGE/appcode
ls $LOWERDIR
ls $UPPERDIR
echo "Deletion of appcode has not happend in lower layer only white out file on upper owned by root"
