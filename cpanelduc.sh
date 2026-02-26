#!/bin/bash
echo "Show Accounts Over 90% Disk Usage"

cat /etc/trueuserdomains | cut -d: -f2 > users
ls /var/cpanel/suspended > suspended
awk 'FNR == NR {T[$1]; next} {for (t in T) sub (t, _)} 1' suspended users > active
#excluding suspended accounts
echo "excluding suspended accounts..."
for i in $(cat active);do
u=($(uapi --user=$i Quota get_quota_info | grep -e megabytes_used | cut -d: -f2 |tr -d \'\"))
l=($(uapi --user=$i Quota get_quota_info | grep -v "under_megabyte_limit" | grep -e megabyte_limit | cut -d: -f2 |tr -d \'\" ))
if [ $l = 0.00 ]; then
echo "excluding ulimited quota accounts..."
else
p=($(echo -e "\n" $u \/ $l | bc -l))
fi
echo -n "$i " >> perc ; echo $p >> perc
done

echo "=========== Result ==============="
echo "=================================="
echo  "Disk usage(%)   Usename"
echo "----------------------------------"
awk '{print $1,$2*100}' perc | awk '$2 >= 90 {print $2,"%"," = ",$1}' | column -t | sort -n
echo "----------------------------------"
rm -f users suspended active perc
