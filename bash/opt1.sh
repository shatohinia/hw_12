#!/bin/bash
 DIR=$1
  echo "Анализируем каталог: $DIR"
   for file in $(find "$DIR" -type f 2>/dev/null); do
	   stat -c "Размер: %s байт | Права: %A | Файл: %n" "$file"
done
