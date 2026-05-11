function Task01 {
    $input_file = "laiendid.txt"
    $output_file = "random.txt"

    # 1. Kontrollime faili olemasolu
    if (Test-Path $input_file) {
        # 2. Võtame juhusliku laiendi
        $laiendid = Get-Content $input_file | Where-Object { $_ -ne "" }
        $juhuslik = $laiendid | Get-Random
        
        # 3. Lisame faili (Out-File -Append lisab uuele reale)
        $juhuslik | Out-File -FilePath $output_file -Append -Encoding utf8
    } else {
        Write-Error "Viga: Faili $input_file ei leitud!"
    }
}