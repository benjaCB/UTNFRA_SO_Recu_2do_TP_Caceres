#!/bin/bash

ARCHIVO=$1
FECHA=$(date +%Y%m%d)

mkdir -p /tmp/Animales/Agua
mkdir -p /tmp/Animales/Tierra/Mamiferos
mkdir -p /tmp/Animales/Tierra/Oviparos

> /tmp/animales.txt

grep -v "^#" "$ARCHIVO" | grep -v "^$" | while read ANIMAL HABITAT
do
    LINEA="$FECHA - Animal: $ANIMAL - Habitat: $HABITAT"
    echo "$LINEA" >> /tmp/animales.txt

    case $HABITAT in
        TM)
            echo "$LINEA" > "/tmp/Animales/Tierra/Mamiferos/${ANIMAL}.txt"
            ;;
        TO)
            echo "$LINEA" > "/tmp/Animales/Tierra/Oviparos/${ANIMAL}.txt"
            ;;
        AG)
            echo "$LINEA" > "/tmp/Animales/Agua/${ANIMAL}.txt"
            ;;
    esac
done
