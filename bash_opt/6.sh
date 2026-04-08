#!/bin/bash

USERNAME=$1

if [ -z "$USERNAME" ]; then
    echo "Укажите имя пользователя! Пример: $0 root"
    exit 1
fi

user_info=$(getent passwd "$USERNAME")

if [ -n "$user_info" ]; then
    uid=$(echo "$user_info" | cut -d: -f3)
    shell=$(echo "$user_info" | cut -d: -f7)
    host=$(hostname)
    
    echo "user $USERNAME exist on $host with ID $uid and command shell $shell"
else
    # Если переменная user_info пустая
    echo "user $USERNAME not exist"
fi
