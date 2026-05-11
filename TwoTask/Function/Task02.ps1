function Task02 {
    $faili_name = "random.txt"

    if (Test-Path $faili_name) {
        Write-Host "fail olemas!"
        
        # Loeme sisu ja loeme elemendid kokku
        $extensions = Get-Content $faili_name | Where-Object { $_ -ne "" }
        $count = $extensions.Count
        
        Write-Host "laiendeid kokku: $count"
    } else {
        Write-Host "kasurealt argument puudub"
    }
}