$packageName = 'volume2.portable'
$url = 'https://github.com/irzyxa/Volume2/releases/download/26.3.0.480/Volume2_26_3_0_480_x64.zip'
$checkSum = 'b5693d423ef58e9123d77585b62d5362a199e2cb8411d860fea68e6adae66bc1'

try {
  $installDir = Join-Path $env:USERPROFILE "AppData\Roaming"
  Install-ChocolateyPath "$installDir"
  $env:Path = "$($env:Path);$installDir"

  Install-ChocolateyZipPackage "$packageName" "$url" "$installDir" -ChecksumType "sha256" -Checksum $checkSum
} catch {
  throw
}
