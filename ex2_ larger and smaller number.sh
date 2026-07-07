#!/bin/bash
##################################
TODAY=$(date +%Y-%m-%d)
OUTPUT="/home/hossein/scripts/script10_$TODAY.log"
##################################
echo "$TODAY" >> "$OUTPUT"
echo "name of the script is $0" >> "$OUTPUT"
echo "=================================" >> "$OUTPUT"
read -p "Please Enter the count of Number for Input: " INPUT
echo "$INPUT numbers to compare" | tee -a "$OUTPUT"
for ((i=1; i<=INPUT; i++))
do
    read -p "Please Enter the ${i} Number: " NUM
    if [ "$i" -eq 1 ]
    then
        MAX=$NUM
        MIN=$NUM
    else
        if [ "$NUM" -gt "$MAX" ]
        then
            MAX=$NUM
        fi
        if [ "$NUM" -lt "$MIN" ]
        then
            MIN=$NUM
        fi
    fi
done

echo "MAX Is Equal $MAX"
echo "MIN Is Equal $MIN"
