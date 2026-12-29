$packageName = 'volume2.portable'
$url = 'https://github.com/irzyxa/Volume2/releases/download/26.4.0.484/Volume2_26_4_0_484_x64.zip'
$checkSum = '244b1d9ef3c8a77d65f68d6bcd942c50fc06d0b015e93f5bdd03cabb516f0c0f'

try {
  $installDir = Join-Path $env:USERPROFILE "AppData\Roaming"
  Install-ChocolateyPath "$installDir"
  $env:Path = "$($env:Path);$installDir"

  Install-ChocolateyZipPackage "$packageName" "$url" "$installDir" -ChecksumType "sha256" -Checksum $checkSum
} catch {
  throw
}
