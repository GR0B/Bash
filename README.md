# Bash
Misc debian bash script

**CA_update.sh** - a script that fixes the issue of Debian Jessie giving a SSL expired error caused by not having the CA cert installed that is used by LetsEncrypt. 


**backup.sh** - A generic debian script that backs up some folders to a tgz. Needs to run as sudo due to the folders selected. 
to use 'crontab -e' then '0 2 * * * /root/backup.sh' to run at 2am every day    

**hashcheck.sh** - Create an csv index of all files in a path with MD5 hash, or compare hash of files with hash in index file. 

**img_truncate.sh** - Truncates and image file to the size of the partitions, useful for if you have imaged a SDcard but not expanded the filesystem and want to take an image of it. !High risk of data lost in not used correctly!

**img_shrink.sh** - A script for shrinking a RPi SDcard image back down to 8GB, also flushes out freespace to make the file more compressable. !High risk of data lost in not used correctly! 

**GenerateFontPreview.sh** - A script to generate previews of ttf true type font files in a folder. Used to generate a preview of all the fonts in Onshape and show which ones support Cyrillic. Works under WSL with ImageMagick installed.  

**speedtest_up_GLen.sh** - A crude upload speedtest bash snippet that uses the Google Lens server. Only requires DD and Curl to be already installed so should work on about any linux install. Note that google lens is not a speedtest server so result is very rough and may get blocked in the future, but was good enough for my once off testing to find a network bottleneck.
