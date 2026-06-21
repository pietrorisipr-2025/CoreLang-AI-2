# Prepare_CoreLangAI2_GitHub_Folders.ps1
# Run this from:
# C:\Users\Pietro\Desktop\Progetti\Corelang\corelangAI\CoreLangAI 2.0 github

$ErrorActionPreference = "Stop"

$Folders = @(
  "bundles",
  "validator",
  "continuity",
  "releases"
)

foreach ($Folder in $Folders) {
  if (!(Test-Path $Folder)) {
    New-Item -ItemType Directory -Path $Folder | Out-Null
  }
}

Write-Host "Folder structure ready."
Write-Host "Place the v40.1 delivery bundle in .\bundles"
Write-Host "Place the v40.1 validator response in .\validator"
Write-Host "Place NEXT_CHAT v50.3, Recovery LITE v50.3, and Roadmap v7 in .\continuity"
Write-Host "Put the full Recovery v50.3 in .\releases only if you want to upload it as a Release asset."
