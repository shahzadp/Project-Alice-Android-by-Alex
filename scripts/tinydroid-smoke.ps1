param(
  [int]$WaitMs = 15000,
  [string]$Tap = '',
  [switch]$NoBuild
)

# Tinydroid debug smoke test for Project-Alice-Android-by-Alex (Gradle root in android\).
# Framework implementation: D:\GitHub-Projects\Alex-Agent-Framework\scripts\tinydroid-smoke.ps1
$framework = 'D:\GitHub-Projects\Alex-Agent-Framework\scripts\tinydroid-smoke.ps1'
& $framework `
  -ProjectDir (Join-Path $PSScriptRoot '..') `
  -ApkCandidates @('android\app\build\outputs\apk\debug\app-debug.apk') `
  -BuildCommand '.\gradlew.bat :app:assembleDebug' `
  -BuildWorkDir 'android' `
  -WaitMs $WaitMs `
  -Tap $Tap `
  -NoBuild:$NoBuild
exit $LASTEXITCODE
