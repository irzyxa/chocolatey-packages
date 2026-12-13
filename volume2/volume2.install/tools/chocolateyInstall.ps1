$packageName = 'volume2.install' 
$installerType = 'EXE'
$url = 'https://github.com/irzyxa/Volume2/releases/download/26.4.0.484/Setup_Volume2_26_4_0_484_x64.zip'
$checkSum = 'b8bde2c9315ca806b2b5b41a905b94a8a5cff3f7ec0f23e4e2c25393115aa725'
$silentArgs = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /RunProgramSettings=0'
$validExitCodes = @(0,1)
$tepmZip = Join-Path $env:TEMP "Setup_Volume2_26_3_0_480_x64.zip"
$tempExe = Join-Path $env:TEMP "Setup_Volume2_26_3_0_480_x64.exe"

try {
  Get-ChocolateyWebFile "$packageName" $tepmZip "$url" -ChecksumType "sha256" -Checksum $checkSum
  Get-ChocolateyUnzip $tepmZip $env:TEMP
  Install-ChocolateyInstallPackage "$packageName" "$installerType" "$silentArgs" $tempExe -validExitCodes $validExitCodes
} catch {
  throw
}
