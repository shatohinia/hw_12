#!/bin/bash
 OUTPUT_FILE=$1
 DIR=$2
 EXT=$3
   echo "Ищем файлы с расширением .$EXT в папке $DIR..."
    find "$DIR" -type f -name "*.$EXT" > "$OUTPUT_FILE"
   echo "Готово! Результат сохранен в файл $OUTPUT_FILE"
  
