#!/bin/bash

NUMBER=$((RANDOM % 100 + 1))
ATTEMPTS=5

echo "Я загадав число від 1 до 100."
echo "У тебе є 5 спроб, щоб його вгадати."

for ((i=1; i<=ATTEMPTS; i++))
do
    echo "Спроба $i з $ATTEMPTS."
    read -p "Введи своє число: " GUESS

    if [[ "$GUESS" -eq "$NUMBER" ]]; then
        echo "Вітаємо! Ви вгадали правильне число."
        exit 0
    elif [[ "$GUESS" -gt "$NUMBER" ]]; then
        echo "Занадто високо."
    else
        echo "Занадто низько."
    fi
done

echo "Вибачте, у вас закінчилися спроби. Правильним числом було $NUMBER"

