#!/bin/bash
##################################
TODAY=`date +%Y-%m-%d`
OUTPUT="/home/hossein/scripts/script9_$TODAY.log"
##################################
echo "$TODAY" >> $OUTPUT
echo "name of the script is $0" >> $OUTPUT
echo "=================================" >> $OUTPUT
### Total numbers to compare together
read -p " Please Enter the Count Number to Compare:" COUNT
echo ""$COUNT" of number to compare" >>  $OUTPUT
NUM=`echo "$NUM" | tr -d 'a-zA-Z'`
if [ "$NUM" -gt 10 ]
then 
        echo " $NUM is larger than 10" | tee -a $OUTPUT
elif [ "$NUM" -eq 10 ]
then 
        echo " $NUM is equal 10 " | tee -a $OUTPUT
else
        echo " $NUM is smaller than 10" | tee -a $OUTPUT
fi
find  /home/hossein/scripts -name "script*.log" -mtime +7 -delete
