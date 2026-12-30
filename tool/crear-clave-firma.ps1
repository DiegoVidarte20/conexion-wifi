# Crea la clave que firma el APK y ayuda a guardarla como secretos en GitHub.
# Se usa UNA sola vez. Haz una copia de seguridad de los dos archivos creados.
param([switch]$SoloCrear)

$ErrorActionPreference = 'Stop'
$android = Join-Path (Split-Path $PSScriptRoot) 'android'
$jks = Join-Path $android 'release.jks'
$props = Join-Path $android 'key.properties'

if ((Test-Path $jks) -ne (Test-Path $props)) {
    throw "Solo existe uno de los dos archivos ($jks, $props). Recupera el otro de tu copia."
}

if (-not (Test-Path $jks)) {
    $keytool = 'C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe'
    if (-not (Test-Path $keytool)) { $keytool = (Get-Command keytool).Source }

    $bytes = New-Object byte[] 24
    $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
    $rng.GetBytes($bytes)
    $env:CLAVE_APK = [BitConverter]::ToString($bytes).Replace('-', '').ToLower()
    try {
        & $keytool -genkeypair -keystore $jks -storetype PKCS12 -alias release `
            -keyalg RSA -keysize 2048 -validity 10000 -dname 'CN=conexion-wifi' `
            -storepass:env CLAVE_APK -keypass:env CLAVE_APK
        if ($LASTEXITCODE -ne 0) { throw 'keytool no pudo crear la clave.' }
        [IO.File]::WriteAllLines($props, [string[]]@(
            'storeFile=release.jks', "storePassword=$env:CLAVE_APK",
            'keyAlias=release', "keyPassword=$env:CLAVE_APK"))
    } finally { Remove-Item Env:CLAVE_APK }
    Write-Host 'Clave creada.'
} else {
    Write-Host 'La clave ya existia; se usa la misma.'
}

if ($SoloCrear) { return }

Start-Process 'https://github.com/DiegoVidarte20/conexion-wifi/settings/secrets/actions/new'
Set-Clipboard ([Convert]::ToBase64String([IO.File]::ReadAllBytes($jks)))
Read-Host '1) Secreto KEYSTORE_BASE64: ya esta copiado, pegalo en GitHub y guarda. Luego pulsa Enter aqui'
$clave = (Get-Content $props | Where-Object { $_ -like 'storePassword=*' }).Substring(14)
Set-Clipboard $clave
Read-Host '2) Crea otro secreto, KEYSTORE_PASSWORD: ya esta copiado, pegalo y guarda. Luego pulsa Enter aqui'
Set-Clipboard ' '
Write-Host 'Listo. Guarda una copia de estos archivos en un lugar privado:'
Write-Host "  $jks"
Write-Host "  $props"
