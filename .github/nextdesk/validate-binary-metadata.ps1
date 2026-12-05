param(
  [Parameter(Mandatory=$true)][string]$Folder,
  [Parameter(Mandatory=$true)][string]$Product,
  [Parameter(Mandatory=$true)][string]$Version,
  [Parameter(Mandatory=$true)][string]$Executable
)
$ErrorActionPreference = 'Stop'
$ownFiles = Get-ChildItem -LiteralPath $Folder -File | Where-Object {
  $_.Name -eq 'rustdesk.exe' -or $_.Name -eq "$Executable.exe" -or
  $_.Name -eq 'librustdesk.dll' -or $_.Name -like "$Executable-$Version-*.exe"
}
if (-not $ownFiles) { throw "No project binaries found in $Folder" }
foreach ($file in $ownFiles) {
  $info = $file.VersionInfo
  if ($info.ProductName -ne $Product -or $info.ProductVersion -ne $Version -or
      $info.FileVersion -ne $Version -or $info.CompanyName -ne 'Nextcom de Costa Rica S.A.') {
    throw "Invalid project metadata: $($file.Name): product=$($info.ProductName), productVersion=$($info.ProductVersion), fileVersion=$($info.FileVersion), company=$($info.CompanyName)"
  }
  Write-Host "Project metadata verified: $($file.Name) / $Product / $Version"
}
# Third-party DLLs and Microsoft system programs keep their original metadata/signatures.
