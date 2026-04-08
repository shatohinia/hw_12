#!/bin/bash

HOST=${1:-127.0.0.1}

echo "Сканируем хост $HOST..."
echo "Свободные (закрытые) порты:"

for port in {80..100}; do
    nc -z -w 1 "$HOST" "$port" &> /dev/null
    
    if [ $? -ne 0 ]; then
        echo "Порт $port свободен"
    fi
done
