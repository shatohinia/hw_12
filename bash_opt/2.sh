#!/bin/bash

LIMIT=80
LOG_FILE="/var/log/disk_space.log"

USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

echo "Текущее использование диска: $USAGE%. Лимит: $LIMIT%"

if [ "$USAGE" -ge "$LIMIT" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') - ВНИМАНИЕ: Диск заполнен на ${USAGE}% (Лимит: ${LIMIT}%)" >> "$LOG_FILE"
    echo "Запись добавлена в лог-файл $LOG_FILE"
else
    echo "Места достаточно. Лог не пишем."
fi
