#!/bin/bash
##################################
TODAY=`date +%Y-%m-%d`
OUTPUT="/home/hossein/scripts/script12_$TODAY.log"
##################################
echo "$TODAY" >> $OUTPUT
echo "name of the script is $0" >> $OUTPUT
echo "=================================" >> $OUTPUT
for i in {5..50}
do
        echo "$i"
done
