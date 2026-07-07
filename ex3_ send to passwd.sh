#!/bin/bash
##################################
TODAY=$(date +%Y-%m-%d)
OUTPUT="/home/hossein/scripts/script11_$TODAY.log"
##################################
read -p " Please Enter IP address:" IP
echo "IP address$IP" >> $OUTPUT
read -p " Enter User Name:" USERN
echo " User Name is: $USERN" >> $OUTPUT
read -p " Enter Password:" PASSN
echo " Password is:" $PASSN
IP=`echo $IP | tr -d [:blank:]`
if ping -c 1 $IP  &>/dev/null
then
echo "IP address$IP" >> $OUTPUT
        scp /etc/passwd $USERN\@$IP:/home/$USERN

else
        echo "Server is not accessible" | tee -a $OUTPUT
fi
