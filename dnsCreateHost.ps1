$zoneName = "datacenter.local"
$csvPath = "pathtoFile\dns.csv"

# Vérification de l'existence du fichier
if (-not (Test-Path $csvPath)) {
    Write-Error "Le fichier CSV est introuvable à l'emplacement : $csvPath"
    return
}

$csvData = Import-Csv -Path $csvPath

foreach ($row in $csvData) {
    # Vérification que les colonnes ne sont pas vides
    if ([string]::IsNullOrWhiteSpace($row.HostName) -or [string]::IsNullOrWhiteSpace($row.IPAddress)) {
        Write-Host "Ligne ignorée : Données manquantes." -ForegroundColor Gray
        continue
    }

    try {
        # Ajout de l'enregistrement A + l'enregistrement PTR (Inverse)
        Add-DnsServerResourceRecordA -Name $row.HostName `
                                     -IPv4Address $row.IPAddress `
                                     -ZoneName $zoneName `
                                     -CreatePtr `
                                     -ErrorAction Stop
        
        Write-Host "Succès : $($row.HostName) ($($row.IPAddress)) ajouté avec PTR." -ForegroundColor Green
    }
    catch {
        Write-Host "Erreur : $($row.HostName) n'a pas pu être ajouté. (Détail : $($_.Exception.Message))" -ForegroundColor Yellow
    }
}