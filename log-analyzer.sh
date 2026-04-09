#!/bin/bash

# Nama file log kita
FILE="praktek.log"

echo "Top 5 IP addresses with the most requests:"
awk '{print $1}' $FILE | sort | uniq -c | sort -rn | head -n 5 | awk '{print $2 " - " $1 " requests"}'
echo ""

echo "Top 5 most requested paths:"
# Karena di data baru kamu ada "GET /home HTTP/1.1", path ada di kolom 7
awk '{print $7}' $FILE | sort | uniq -c | sort -rn | head -n 5 | awk '{print $2 " - " $1 " requests"}'
echo ""

echo "Top 5 response status codes:"
# Status code ada di kolom 9
awk '{print $9}' $FILE | sort | uniq -c | sort -rn | head -n 5 | awk '{print $2 " - " $1 " requests"}'
echo ""

echo "Top 5 user agents:"
# Mengambil teks di dalam tanda kutip terakhir
awk -F'"' '{print $6}' $FILE | sort | uniq -c | sort -rn | head -n 5 | awk '{print $2 " - " $1 " requests"}'
