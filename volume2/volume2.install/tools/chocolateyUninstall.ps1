$packageName = "volume2.install"
$installerType = 'EXE'
$silentArgs = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
$validExitCodes = @(0,1)

# The Inno Setup uninstall entry, so a custom install folder works too
$uninstallKey = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{7BB144BD-8351-4D99-A2C0-D1755C69BAD1}_is1'
$appDir = (Get-ItemProperty $uninstallKey -ErrorAction SilentlyContinue).UninstallString
if (-not $appDir) {
  Write-Warning "Volume2 is not installed; nothing to uninstall."
  return
}
$appDir = $appDir.Trim('"')

try {
  Uninstall-ChocolateyPackage $packageName "$installerType" "$silentArgs" "$appDir" -validExitCodes $validExitCodes
} catch {
    throw
}