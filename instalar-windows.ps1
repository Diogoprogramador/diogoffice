# Instalador do DiogOffice Desktop (Windows)
# Copia o app para %LOCALAPPDATA%\DiogOffice e cria atalhos no Desktop e no Menu Iniciar.
# Como usar: abra o PowerShell nesta pasta e rode:
#   powershell -ExecutionPolicy Bypass -File .\instalar-windows.ps1
$ErrorActionPreference = 'Stop'

$Src = $PSScriptRoot
if (-not $Src) { $Src = (Get-Location).Path }

if ($env:LOCALAPPDATA) {
  $Dest = Join-Path $env:LOCALAPPDATA 'DiogOffice'
} else {
  $Dest = Join-Path $HOME 'DiogOffice'
}

New-Item -ItemType Directory -Force -Path $Dest | Out-Null

$files = @(
  'index.html',
  'manifest.webmanifest',
  'service-worker.js',
  'icon-512.png',
  'icon-192.png',
  'icon-180.png',
  'DiogOffice.ico',
  'diogoffice-desktop.sh',
  'instalar-desktop.sh',
  'DiogOffice.bat',
  'instalar-windows.ps1',
  'LICENSE',
  'README.md'
)
foreach ($f in $files) {
  $origem = Join-Path $Src $f
  if (Test-Path $origem) {
    Copy-Item -Force $origem (Join-Path $Dest $f)
  }
}

function Novo-Atalho($LinkPath, $TargetBat, $IconPath) {
  $ws = New-Object -ComObject WScript.Shell
  $atalho = $ws.CreateShortcut($LinkPath)
  $atalho.TargetPath = $TargetBat
  $atalho.WorkingDirectory = Split-Path $TargetBat
  if (Test-Path $IconPath) { $atalho.IconLocation = "$IconPath,0" }
  $atalho.Description = 'DiogOffice - suite de escritorio gratuita'
  $atalho.Save()
}

$Bat = Join-Path $Dest 'DiogOffice.bat'
$Ico = Join-Path $Dest 'DiogOffice.ico'

$Desktop = [Environment]::GetFolderPath('Desktop')
Novo-Atalho (Join-Path $Desktop 'DiogOffice.lnk') $Bat $Ico

$Programs = [Environment]::GetFolderPath('Programs')
Novo-Atalho (Join-Path $Programs 'DiogOffice.lnk') $Bat $Ico

Write-Host ''
Write-Host "DiogOffice instalado em: $Dest"
Write-Host 'Icone criado na Area de Trabalho e no Menu Iniciar.'
Write-Host 'Para abrir: clique no icone DiogOffice (ou rode DiogOffice.bat).'
Write-Host 'Funciona offline depois de instalado.'
Read-Host 'Pressione Enter para fechar'
