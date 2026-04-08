#!/bin/bash
useradd site-admin 2>/dev/null
useradd site-dev 2>/dev/null

mkdir -p /opt/bookstore/{bin,docs,lib,src/{controllers,models,views},tests/{integration,unit}}

chown -R site-admin:site-dev /opt/bookstore

if [ -d "/opt/bookstore" ]; then
    mkdir -p /var/log/bookstore
    current_date=$(date '+%Y-%m-%d-%H')
    echo "project bookstore created at $current_date" >> /var/log/bookstore/creation.log
    echo "Успех! Проект создан, лог записан."
else
    echo "Ошибка при создании проекта."
fi
