#!/bin/bash 

if [ "$#" -ne 1 ] ||[[ ! "1" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
	echo "Error: provide one IPv4-like address" 
	exit 1
fi

ip="$1"
pattern="(^|[^0-9.])${ip//./\\.}([^0-9.]|$)"

auth="exam-data/case/logs/auth.log"
firewall="exam-data/case/logs/firewall.log"
iocs="exam-data/intel/iocs.txt"

failed=$(grep -F "Failed password" "auth" | grep -Fc " from$ip ")
accepted=$(grep -F"Accepted password" "$auth" | grep -Fc " from $ip ")

if [ "$failed" -eq 0]; then
	risk="NONE"
elif [ "$failed" -le 4]; then 
	risk="LOW"
elif [ "$failed" -le 9]; then 
	risk="Medium"
else ris="HIGH"

echo "IP	:$ip"
echo "Failed	:$failed"
echo "Accepted	:$accepted"
echo "Risk	:$risk"

if grep =Fxq -- "$ip" "$iocs"; then
	echo "IOC	:yes"
else
	Echo "IOC	:no"
fi

if grep -Eq "$pattern" "$firewall"; then
grep -E "$pattern" "$firewall"
else
	echo "Firewall : no etries"
fi

if [ "$failed" -gt 0 ] && [ "$accepted" -gt 0 ]; then
	echo "Warning: successful login after failed attempts"
fi

found=0
while IFS= read -r -d '' log; do
    if grep -Eq "$pattern" "$log"; then
        found=1
        break
    fi
done < <(find exam-data/case/logs -type f -print0)

if [ "$found" -eq 1 ]; then
    exit 0
else
    exit 3
fi
