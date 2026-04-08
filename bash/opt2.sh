#!/bin/bash

SEARCH_STR=$1
DIR=$2
 echo "Ищем строку '$SEARCH_STR' в каталоге '$DIR'..."
  find "$DIR" -type f 2> >(grep "Permission denied" | sed 's/find: /ВНИМАНИЕ! Нет доступа к: /' >&2) | while read file; do
  if grep -q "$SEARCH_STR" "$file" 2>/dev/null; then
        size=$(stat -c "%s" "$file")
        echo "НАЙДЕНО -> Путь: $file | Размер: $size байт"
    fi
done

