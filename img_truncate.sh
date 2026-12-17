#!/bin/bash
set -e
echo "Robert Sturzbecher 2026-04-01"
echo "Truncate .img disk image file to end of last partition +10MB"
echo "################"
IMG="$1"

if [ -z "$IMG" ]; then
    echo "Usage: img_truncate.sh disk.img"
    exit 1
fi

IMG_SIZE=$(stat -c%s "$IMG")
echo "$IMG size is $IMG_SIZE bytes"

echo "fdisk output ###############"
fdisk -l $IMG

echo "parted output ###############"
parted -ms $IMG print
echo "parted output Bytes ###############"
parted -ms $IMG unit B print


# get the end of the last partition 
PART_END=$(parted -ms "$IMG" unit B print | tail -n 1 | cut -d: -f3 | tr -d B) 

echo "################"
echo "Detected partend : $PART_END"
echo "################"
echo "!! Will truncated $IMG to $(( PART_END + 10485760)) bytes ($(( (PART_END + 10485760)/1000000))MB) to match partition size + 10MB"
read -n 1 -p "Press Y to continue or any other key to quit: " key
echo    # move to next line
if [[ "$key" =~ [Yy] ]]; then
	# truncate the image file 10MB past the end of the last partition, make sure is multiples of sector size (512) 
	truncate -s $(( PART_END + 10485760)) "$IMG"
else
    echo "Aborting..."
    exit 1
fi
echo "Done."

IMG_SIZE=$(stat -c%s "$IMG")
echo "$IMG size is now $IMG_SIZE bytes"

echo "new fdisk output ###############"
fdisk -l $IMG

echo "new parted output ###############"
parted -ms $IMG print


