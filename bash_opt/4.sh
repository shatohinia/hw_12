#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Ошибка: укажите имя службы. Пример: $0 nginx sshd"
    exit 1
fi

for proc in "$@"; do
    # Считаем процессы
    count=$(pgrep -c "$proc")
    echo "$proc $count"
done
