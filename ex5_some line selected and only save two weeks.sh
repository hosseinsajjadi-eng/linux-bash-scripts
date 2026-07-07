#!/bin/bash
##################################
TODAY=`date +%Y-%m-%d`
OUTPUT="/home/hossein/scripts/script13_$TODAY.log"
OUT="/home/hossein/scripts/$TODAY.log" 
##################################
echo "$TODAY" >> $OUTPUT
echo "name of the script is $0" >> $OUTPUT
echo "=================================" >> $OUTPUT
cut -d ":" -f 1,3 /etc/passwd | tee -a "$OUT"
find /home/hossein/scripts -name "20*.log" -type f  -mtime +2 -delete
