#!/bin/bash
##################################
TODAY=`date +%Y-%m-%d`
OUTPUT="/home/hossein/scripts/script7_$TODAY.log"
##################################
echo "$TODAY" >> $OUTPUT
echo "name of the script is $0" >> $OUTPUT
echo "=================================" >> $OUTPUT
read -p " Enter IP Address:" IP
echo "$IP" | tee -a $OUTPUT
### delete charector in IP Address
IP=`echo "$IP" | tr -d 'a-zA-Z'`
### numer of DOTs
DOT=`echo "$IP" | tr -cd "." | wc -c`
while [ $DOT -ne 3 ]
do 
        echo " Invalid IP Format" | tee -a $OUTPUT
        read -p " Enter IP Address:" IP
        DOT=`echo "$IP" | tr -cd "." | wc -c`
done
for i in 1 2 3 4
do
    IP_PART=`echo "$IP" | cut -d "." -f $i`

while  [ $IP_PART -lt 0 ] || [ $IP_PART -gt 255 ] || [ -z $IP_PART ]
do
        echo " Invalid IP Format" | tee -a $OUTPUT
        read -p " Enter IP Address:" IP
        IP_PART=`echo "$IP" | cut -d "." -f $i`
    done
done
if  ping -c 1 "$IP" >> /dev/null
         then
                 echo "server is avilable" | tee -a $OUTPUT
          else
                  echo "server is not available!" | tee -a $OUTPUT
fi
#echo $$
