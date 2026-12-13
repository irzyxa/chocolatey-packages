$packageName = 'volume2.install' 
$installerType = 'EXE'
$url = 'https://github.com/irzyxa/Volume2/releases/download/26.3.0.480/Setup_Volume2_26_3_0_480_x64.zip'
$checkSum = 'b534f781b507bce9bfe752b02dbef7d508320ed1bff292b49666b6c1b79b9e83'
$silentArgs = '/silent RunProgramSettings_off'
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
