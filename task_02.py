# Ülesanne 2: Laiendite loendamine
import os

def main():
    faili_nimi = "random.txt"

    # Kontrollime faili olemasolu
    if os.path.isfile(faili_nimi):
        print("fail olemas!")
        
        # Loeme kõik laiendid listi
        with open(faili_nimi, 'r') as f:
            laiendid = [rida.strip() for rida in f if rida.strip()]
        
        # Kuvame loendatud summa
        print(f"laiendeid kokku: {len(laiendid)}")
    else:
        # Bash skriptis oli teade "kasurealt argument puudub", kordame seda siin
        print("kasurealt argument puudub")

if __name__ == "__main__":
    main()