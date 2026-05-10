param(
    [Parameter(Mandatory=$true)]
    [string]$RutaInicial,

    [Parameter(Mandatory=$true)]
    [string]$NomCercat
)

Write-Host "Buscando '$NomCercat' en '$RutaInicial'..." -ForegroundColor Cyan

$Resultat = Get-ChildItem -Path $RutaInicial -Filter $NomCercat -Recurse -ErrorAction SilentlyContinue

if ($Resultat) {
    Write-Host "Se ha encontrado el elemento en:" -ForegroundColor Green
    $Resultat | Select-Object FullName
} else {
    Write-Host "No se ha encontrado ningún elemento que coincida." -ForegroundColor Yellow
}

Write-Host "`nPresiona Enter para cerrar esta ventana..." -ForegroundColor DarkGray
Read-Host