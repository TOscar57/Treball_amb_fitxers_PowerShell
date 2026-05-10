param(
    [Parameter(Mandatory=$true)]
    [string]$Origen,

    [Parameter(Mandatory=$true)]
    [string]$Desti
)

if (-not (Test-Path -Path $Origen)) {
    Write-Error "La ruta d'origen no existeix."
    return
}

$Data = Get-Date -Format "yyyyMMdd_HHmmss"
$RutaFinal = Join-Path -Path $Desti -ChildPath "Backup_$Data"

try {
    Write-Host "Iniciant la còpia de seguretat a: $RutaFinal" -ForegroundColor Cyan
    
    New-Item -ItemType Directory -Path $RutaFinal -Force | Out-Null
    
    Copy-Item -Path "$Origen\*" -Destination $RutaFinal -Recurse -Force
    
    Write-Host "Còpia de seguretat completada amb èxit!" -ForegroundColor Green
}
catch {
    Write-Host "Error durant la còpia: $($_.Exception.Message)" -ForegroundColor Red
}