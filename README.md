# Skriptimise ja Versioonihalduse Projekt

See projekt on valminud õppeülesande raames, kus eesmärgiks on luua funktsionaalsed skriptid kolmes erinevas keeles: Bash, Python ja PowerShell. Projekt keskendub failitöötlusele, juhuslikkuse genereerimisele ja koodi sünkroonimisele GitHubi kaudu.

## Projekti Struktuur

Projekti juurkataloog on nimetatud kasutaja eesnime järgi (rasmus) ja sisaldab järgmisi komponente:

```
rasmus/
├── laiendid.txt         # Sisendfail 10 erineva faililaiendiga
├── random.txt           # Skriptide poolt genereeritud väljundfail
├── task_01.sh           # Bash skript juhusliku laiendi valimiseks
├── task_02.sh           # Bash skript laiendite loendamiseks
├── task_01.py           # Pythoni versioon ülesandest 1
├── task_02.py           # Pythoni versioon ülesandest 2
└── TwoTask/             # PowerShelli mooduli kataloog
    ├── TwoTask.psm1     # Mooduli peafail (funktsioonide laadimine)
    ├── TwoTask.psd1     # Mooduli manifest
    └── Function/        # Kataloog eraldiseisvate funktsioonide jaoks
        ├── Task01.ps1   # PowerShelli funktsioon ülesandele 1
        └── Task02.ps1   # PowerShelli funktsioon ülesandele 2
```

## Funktsionaalsus

### Ülesanne 1 (Task01)

Kontrollib sisendfaili laiendid.txt olemasolu.

Valib failist ühe juhusliku rea (faililaiendi).

Lisab valitud laiendi faili random.txt uuele reale ilma varasemat sisu kustutamata.

### Ülesanne 2 (Task02)

Kontrollib faili random.txt olemasolu.

Loeb kokku, mitu rida (laiendit) on faili lisatud.

Väljastab tulemuse kasutajale.

## Kasutamine

#### Bash

Käivitage skriptid Linuxi terminalis või Git Bashis:

```bash
bash task_01.sh
bash task_02.sh
```

#### Python

Veenduge, et Python 3 on installitud:

```bash
python3 task_01.py
python3 task_02.py
```

#### PowerShell (Linuxis pwsh kaudu)

Käivitage PowerShell: pwsh

Importige moodul:
```pwsh
Import-Module ./TwoTask/TwoTask.psd1
```

Kasutage käske:
```
Task01
Task02
```

Versioonihaldus

Projekt kasutab GitHubi tsentraalseks sünkroonimiseks Linuxi ja Windowsi masinate vahel.

Töövoog:

git pull - too värsked muudatused.

Teosta muudatused ja testi koodi.

git add . ja git commit -m "Selgitus" - salvesta muudatused.

git push - lükka muudatused serverisse.

Autor: Rasmus