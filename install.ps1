<#
  FAC - Bootstrap de Instalacao 1-Linha (Windows)
  Uso: irm https://get.seudominio.com/install.ps1 | iex
#>
$ErrorActionPreference = "Stop"

# Altere para o seu usuario/organizacao e repositorio de Releases
$ReleaseRepo = if ($env:FAC_RELEASE_REPO) { $env:FAC_RELEASE_REPO } else { "Le0odev/fac-installer" }
$InstallDir  = if ($env:FAC_INSTALL_DIR)  { $env:FAC_INSTALL_DIR }  else { "C:\FAC" }
$Version     = if ($env:FAC_VERSION)      { $env:FAC_VERSION }      else { "latest" }

Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "   FAC - Baixando pacote oficial de implantacao..." -ForegroundColor Cyan
Write-Host "==================================================================" -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

$ZipUrl = if ($Version -eq "latest") {
  "https://github.com/$ReleaseRepo/releases/latest/download/fac-deploy.zip"
} else {
  "https://github.com/$ReleaseRepo/releases/download/v$($Version.TrimStart('v'))/fac-deploy.zip"
}

$TmpZip = Join-Path $env:TEMP "fac-deploy.zip"
Write-Host "Baixando de $ZipUrl ..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $ZipUrl -OutFile $TmpZip -UseBasicParsing

Write-Host "Extraindo em $InstallDir ..." -ForegroundColor Yellow
Expand-Archive -Path $TmpZip -DestinationPath $InstallDir -Force
Remove-Item $TmpZip -Force -ErrorAction SilentlyContinue

$Installer = Join-Path $InstallDir "scripts\instalar.ps1"
if (!(Test-Path $Installer)) {
  Write-Error "Script instalar.ps1 nao encontrado em $InstallDir."
  exit 1
}

& powershell -ExecutionPolicy Bypass -File $Installer