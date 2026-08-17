#!/bin/bash
read -p "Enter City name : " city_name
curl -s -O wttr.in/${city_name}?format=j1
touch temp.txt
grep -i tempC ${city_name}| sed -n '2,9p' | cut -d'"' -f4 > temp.txt
Sum=0
# for ((i=1;i<=8;i++));do
#     N=$i 
#     T_VAR=$(sed -n "${N}p" temp.txt)
#     SUM_VAR=$((SUM_VAR+T_VAR))
# done
mapfile -t numbers < temp.txt
for ((i=0;i<8;i++))do 
    Sum=$((Sum+numbers[i]))
done

Average=$((Sum/8))
echo "avg temp in $city_name : $Average"
rm -f ${city_name} temp.txt
