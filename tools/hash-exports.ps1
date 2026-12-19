# Γράφει SHA-256, μέγεθος και ημερομηνία κάθε export σε exports/EXPORTS.sha256.md
# Χρήση (PowerShell):  .\tools\hash-exports.ps1 -Path "D:\φάκελος\με\τα\exports"
param([Parameter(Mandatory=$true)][string]$Path)
$out = Join-Path $PSScriptRoot "..\exports\EXPORTS.sha256.md"
New-Item -ItemType Directory -Force -Path (Split-Path $out) | Out-Null
"# claude.ai exports — αποτυπώματα`n" | Set-Content -Encoding utf8 $out
"Υπολογίστηκε: $((Get-Date).ToUniversalTime().ToString('yyyy-MM-dd HH:mm')) UTC`n" | Add-Content -Encoding utf8 $out
"| Αρχείο | Bytes | Τελευταία αλλαγή | SHA-256 |" | Add-Content -Encoding utf8 $out
"|---|---|---|---|" | Add-Content -Encoding utf8 $out
Get-ChildItem -Path $Path -File -Recurse -Include *.zip,*.json | Sort-Object LastWriteTime | ForEach-Object {
  $h = (Get-FileHash -Algorithm SHA256 $_.FullName).Hash.ToLower()
  "| $($_.Name) | $($_.Length) | $($_.LastWriteTime.ToString('yyyy-MM-dd')) | ``$h`` |" | Add-Content -Encoding utf8 $out
}
Write-Host "OK -> $out"
