param(
    [string]$ClientPath = ".\Client - LIMPO.exe"
)

$ErrorActionPreference = "Stop"
$ExpectedHash = "DA5519D9D179918EE70C083C29515EDFF2DFE5ED2150E70D11A99E140043BE59"

if (-not (Test-Path -LiteralPath $ClientPath)) {
    Write-Host ""
    Write-Host "ERRO: cliente não encontrado em:" -ForegroundColor Red
    Write-Host "  $ClientPath"
    Write-Host ""
    Write-Host "Coloque este script, ddraw.dll e Client - LIMPO.exe na mesma pasta."
    exit 1
}

$ActualHash = (Get-FileHash -LiteralPath $ClientPath -Algorithm SHA256).Hash.ToUpperInvariant()

Write-Host ""
Write-Host "Cliente: $ClientPath"
Write-Host "SHA-256 encontrado: $ActualHash"
Write-Host "SHA-256 esperado:   $ExpectedHash"
Write-Host ""

if ($ActualHash -ne $ExpectedHash) {
    Write-Host "CLIENTE DIFERENTE: não use esta DLL neste executável." -ForegroundColor Red
    exit 2
}

if (-not (Test-Path -LiteralPath ".\ddraw.dll")) {
    Write-Host "ERRO: ddraw.dll não está na mesma pasta." -ForegroundColor Red
    exit 3
}

Write-Host "CLIENTE COMPATÍVEL. A ddraw.dll pode ser testada." -ForegroundColor Green
exit 0
