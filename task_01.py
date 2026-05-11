# Ülesanne 1: Juhusliku laiendi valimine
import os
import random

def main():
    sisend_fail = "laiendid.txt"
    valjund_fail = "random.txt"

    # 1. Kontrollime, kas sisendfail on olemas
    if not os.path.isfile(sisend_fail):
        print(f"Viga: Faili {sisend_fail} ei leitud!")
        return

    # 2. Loeme kõik laiendid listi
    with open(sisend_fail, 'r') as f:
        laiendid = f.read().splitlines()
    
    # Eemaldame tühjad read, kui neid on
    laiendid = [l for l in laiendid if l]

    if laiendid:
        # 3. Valime juhusliku laiendi
        juhuslik_laiend = random.choice(laiendid)
        
        # 4. Lisame selle faili random.txt (režiim 'a' tähendab append/lisa)
        with open(valjund_fail, 'a') as f:
            f.write(juhuslik_laiend + "\n")
    else:
        print("Fail laiendid.txt on tühi!")

if __name__ == "__main__":
    main()