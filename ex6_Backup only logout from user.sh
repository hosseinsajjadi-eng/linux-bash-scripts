#!/bin/bash
##################################
TODAY=`date +%Y-%m-%d`
OUTPUT="/home/hossein/scripts/script14_$TODAY.log"
##################################
##vim .bash_logout##
###!/bin/bash###
###/home/hossein/scripts/script14.sh###
##################################
echo "$TODAY" >> $OUTPUT
echo "name of the script is $0" >> $OUTPUT
echo "=================================" >> $OUTPUT
 tar -zvcf ~/scripts/Backup_home_$TODAY.tar.gz /home/$USER >> "$OUTPUT" 2>&1
echo " Backup do it" | tee -a $OUTPUT
