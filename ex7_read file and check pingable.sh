#!/bin/bash
##################################
TODAY=$(date +%Y-%m-%d)
OUTPUT="/home/hossein/scripts/script16_$TODAY.log"
INPUT="/home/hossein/scripts/IP.txt"
##################################
echo "$TODAY" >> "$OUTPUT"
echo "name of the script is $0" >> "$OUTPUT"
W=$(wc -l < IP.txt)
for ((i=1; i<=W; i++))
do
        LINE=`sed -n "${i}p" $INPUT`
        if ping -c 1 $LINE > /dev/null
        then
                echo | tee -a $OUTPUT
                echo "IP Address $LINE is pingable" | tee -a $OUTPUT
                # NS=`nslookup $LINE | cut -d "=" -f 2`
                NS=`nslookup $LINE 2>/dev/null | awk -F'= ' '/name =/ {print $2}'`
                #echo | tee -a $OUTPUT
                echo $"------------HOSTNAME SERVER $LINE is----------------" | tee -a $OUTPUT
                echo " Name the Hostname Server is $NS" | tee -a $OUTPUT
       else
                echo "IP Address $LINE is not pingable" | tee -a $OUTPUT
        fi
done
