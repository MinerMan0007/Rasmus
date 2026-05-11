#!/bin/bash
# loe laiendite faili (failinimi on skriptis, mitte käsureal!)
# faili olemasolu tuleb kontrollida!
# võta üks juhuslik laiend failist ja lisa uude faili nimega random.txt
# iga kord kui skripti käivitatakse, lisataks faili üks uus laiend uuele reale!
# Käivitades näiteks skripti 100 korda, siis on random.txt failist 100 rida ja suvalised laiendid (jah neid on seal korduvalt)

# kui skriptis töötab, proovi käsurealt käivitada skripti 100 korda!
# (automaatselt!)

# Defineerime failinimed
INPUT_FILE="laiendid.txt"
OUTPUT_FILE="random.txt"

# 1. Kontrollime, kas sisendfail on olemas
if [ ! -f "$INPUT_FILE" ]; then
    echo "Viga: Faili $INPUT_FILE ei leitud!"
    exit 1
fi

# 2. Võtame juhusliku laiendi
# shuf -n 1 valib failist ühe juhusliku rea
RANDOM_EXT=$(shuf -n 1 "$INPUT_FILE")

# 3. Lisame laiendi faili random.txt uuele reale
# >> märk lisab teksti faili lõppu (ei kirjuta üle)
echo "$RANDOM_EXT" >> "$OUTPUT_FILE"