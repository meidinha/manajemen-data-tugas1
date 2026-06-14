#!/bin/bash

while read user
do
    sudo useradd -m $user
    echo "$user:$user@123" | sudo chpasswd
    echo "User $user berhasil dibuat"
done < users.txt
