#!/bin/bash

used=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
free=$((100-used))

echo "Notifikasi: Space HDD anda tinggal $free%"

