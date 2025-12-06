#!/bin/bash  
  
temperatures=()  

celsius_to_fahrenheit() {  
    local celsius=$1  
    echo "scale=2; ($celsius * 9/5) + 32" | bc  
}  

fahrenheit_to_celsius() {  
    local fahrenheit=$1  
    echo "scale=2; ($fahrenheit - 32) * 5/9" | bc  
}   

add_temperature() {  
    read -p "Введите температуру (только число): " temp  
    temperatures+=("$temp")  
    echo "Температура добавлена."  
}  

show_temperatures() {  
    read -p "Выберите шкалу для отображения (C/F): " scale  
      
    echo "Список температур:"  
    for temp in "${temperatures[@]}"; do  
        if [[ "$scale" == "C" ]]; then  
            echo "$temp°C = $(celsius_to_fahrenheit $temp)°F"  
        elif [[ "$scale" == "F" ]]; then  
            echo "$temp°F = $(fahrenheit_to_celsius $temp)°C"  
        else  
            echo "Неверный выбор шкалы"  
            return  
        fi  
    done  
}  

main_menu() {  
    while true; do  
        echo "  
        1. Добавить температуру  
        2. Показать температуры  
        3. Выход  
        "  
        read -p "Выберите действие: " choice  
          
        case $choice in  
            1) add_temperature ;;  
            2) show_temperatures ;;  
            3) exit 0 ;;  
            *) echo "Неверный выбор" ;;  
        esac  
    done  
}  

main_menu 