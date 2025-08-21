Write-Host "== KDMPS Gagel setup =="
flutter pub get
if (!(Test-Path android)) { flutter create . }

$gradle = "android/app/build.gradle"
$manifest = "android/app/src/main/AndroidManifest.xml"
$strings = "android/app/src/main/res/values/strings.xml"

if (Test-Path $gradle) {
  (Get-Content $gradle) -replace 'applicationId ".*"', 'applicationId "com.kdmps.gagel"' | Set-Content $gradle
}
if (Test-Path $manifest) {
  (Get-Content $manifest) -replace 'package="[^"]*"', 'package="com.kdmps.gagel"' | Set-Content $manifest
  (Get-Content $manifest) -replace 'android:label="[^"]*"', 'android:label="KDMPS Gagel"' | Set-Content $manifest
}
if (Test-Path $strings) {
  (Get-Content $strings) -replace '<string name="app_name">.*</string>', '<string name="app_name">KDMPS Gagel</string>' | Set-Content $strings
}
Write-Host "Done. Build with: flutter build apk --release"
