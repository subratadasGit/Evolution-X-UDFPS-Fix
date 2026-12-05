<#
.SYNOPSIS
  Builds UdfpsAnimations.apk and UdfpsIcons.apk with the Android SDK command-line tools.

.DESCRIPTION
  No Gradle needed. Uses the newest installed build-tools and platform, the JDK bundled
  with Android Studio, and signs with APK Signature Scheme v2/v3.
  Output goes to .\out\

.EXAMPLE
  .\build.ps1 -Keystore C:\keys\udfps.jks -KeyAlias udfps
  (asks for the keystore password)

.EXAMPLE
  $env:UDFPS_KS_PASS = '...'; .\build.ps1 -Keystore C:\keys\udfps.jks
#>
param(
    [Parameter(Mandatory = $true)][string]$Keystore,
    [string]$KeyAlias = 'udfps',
    [string]$SdkPath = "$env:LOCALAPPDATA\Android\Sdk",
    [string]$JdkPath = 'C:\Program Files\Android\Android Studio\jbr',
    [int]$MinSdk = 30
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$out = Join-Path $root 'out'

function Invoke-Tool {
    param([string]$Exe, [string[]]$ToolArgs)
    # Windows PowerShell 5.1 turns native stderr into errors; collect it as text instead.
    $old = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $lines = & $Exe @ToolArgs 2>&1 | ForEach-Object {
            if ($_ -is [System.Management.Automation.ErrorRecord]) { "$($_.TargetObject)" } else { "$_" }
        }
        $code = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $old
    }
    # Hide the harmless JDK "restricted method" warnings printed by apksigner.
    $lines | Where-Object { $_.Trim() -and $_ -notmatch '^WARNING: (A restricted method|java\.lang\.System::|Use --enable-native-access|Restricted methods)' } |
        ForEach-Object { Write-Host "  $_" }
    if ($code -ne 0) { throw "$([IO.Path]::GetFileName($Exe)) failed with exit code $code" }
}

# --- Locate tools -------------------------------------------------------------
if (-not (Test-Path $SdkPath)) { throw "Android SDK not found at $SdkPath (pass -SdkPath)" }
if (-not (Test-Path "$JdkPath\bin\java.exe")) { throw "JDK not found at $JdkPath (pass -JdkPath)" }
if (-not (Test-Path $Keystore)) { throw "Keystore not found: $Keystore (see README for the keytool command)" }

$bt = Get-ChildItem "$SdkPath\build-tools" -Directory |
    Where-Object { $_.Name -match '^\d+(\.\d+)*$' } |
    Sort-Object { [version]$_.Name } | Select-Object -Last 1
if (-not $bt) { throw 'No build-tools installed. Install "Android SDK Build-Tools" in SDK Manager.' }

$platform = Get-ChildItem "$SdkPath\platforms" -Directory |
    Where-Object { $_.Name -match '^android-(\d+(\.\d+)?)$' -and (Test-Path "$($_.FullName)\android.jar") } |
    Sort-Object { [version](($_.Name -replace '^android-', '') + '.0') } | Select-Object -Last 1
if (-not $platform) { throw 'No SDK platform installed. Install "Android SDK Platform" in SDK Manager.' }

$targetSdk = [int](($platform.Name -replace '^android-', '') -split '\.')[0]
$aapt2 = "$($bt.FullName)\aapt2.exe"
$zipalign = "$($bt.FullName)\zipalign.exe"
$apksigner = "$($bt.FullName)\apksigner.bat"
$androidJar = "$($platform.FullName)\android.jar"

$env:JAVA_HOME = $JdkPath
$env:PATH = "$JdkPath\bin;$env:PATH"

Write-Host "build-tools : $($bt.Name)"
Write-Host "platform    : $($platform.Name) (targetSdk $targetSdk, minSdk $MinSdk)"

# --- Keystore password ----------------------------------------------------------
$pass = $env:UDFPS_KS_PASS
if (-not $pass) {
    $secure = Read-Host -AsSecureString 'Keystore password'
    $pass = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
        [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure))
}
# apksigner reads the password from this variable, so it never appears on a command line.
$env:UDFPS_KS_PASS_INTERNAL = $pass

# --- Build ------------------------------------------------------------------------
New-Item -ItemType Directory -Force $out | Out-Null

foreach ($module in 'UdfpsAnimations', 'UdfpsIcons') {
    $src = Join-Path $root $module
    $work = Join-Path $out "tmp-$module"
    $apk = Join-Path $out "$module.apk"
    Write-Host "`n=== $module"
    if (Test-Path $work) { Remove-Item -Recurse -Force $work }
    New-Item -ItemType Directory -Force $work | Out-Null

    Invoke-Tool $aapt2 @('compile', '--dir', "$src\res", '-o', "$work\res.zip")
    Invoke-Tool $aapt2 @('link', '-o', "$work\unsigned.apk", '-I', $androidJar,
        '--manifest', "$src\AndroidManifest.xml",
        '--min-sdk-version', "$MinSdk", '--target-sdk-version', "$targetSdk", "$work\res.zip")
    Invoke-Tool $zipalign @('-p', '-f', '4', "$work\unsigned.apk", "$work\aligned.apk")
    Invoke-Tool $apksigner @('sign', '--ks', $Keystore, '--ks-key-alias', $KeyAlias,
        '--ks-pass', 'env:UDFPS_KS_PASS_INTERNAL', '--key-pass', 'env:UDFPS_KS_PASS_INTERNAL',
        '--v1-signing-enabled', 'false', '--v2-signing-enabled', 'true', '--v3-signing-enabled', 'true',
        '--v4-signing-enabled', 'false',
        '--out', $apk, "$work\aligned.apk")

    Invoke-Tool $zipalign @('-c', '-p', '4', $apk)
    Invoke-Tool $apksigner @('verify', $apk)
    Remove-Item -Recurse -Force $work
    Write-Host ("OK  {0}  ({1:N1} MB)" -f $apk, ((Get-Item $apk).Length / 1MB))
}
Remove-Item Env:\UDFPS_KS_PASS_INTERNAL -ErrorAction SilentlyContinue
