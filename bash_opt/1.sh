#!/bin/bash

cpu=$(nproc)
os=$(awk -F= '/^NAME/{print $2}' /etc/os-release | tr -d '"' | awk '{print $1}')
ip=$(hostname -I | awk '{print $1}')

printf "%-10s %-15s %-15s\n" "cpu" "os" "ipv4"
printf "%-10s %-15s %-15s\n" "$cpu" "$os" "$ip"
