# ============================================
# Gradle/Selenium Diagnostic Script
# ============================================

Write-Host "=== SYSTEM INFO ===" -ForegroundColor Cyan
Write-Host "OS: $([System.Environment]::OSVersion.VersionString)"
Write-Host "Java Version:"
java -version 2>&1 | ForEach-Object { Write-Host "  $_" }
Write-Host ""

Write-Host "=== GRADLE INFO ===" -ForegroundColor Cyan
gradle --version 2>&1 | Select-String -Pattern "Gradle|JVM|OS" | ForEach-Object { Write-Host "  $_" }
Write-Host ""

Write-Host "=== GRADLE PROPERTIES ===" -ForegroundColor Cyan
$gradleProps = "$PSScriptRoot\gradle.properties"
if (Test-Path $gradleProps) {
    Get-Content $gradleProps | ForEach-Object { Write-Host "  $_" }
} else {
    Write-Host "  [NOT FOUND] gradle.properties" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== GLOBAL GRADLE PROPERTIES ===" -ForegroundColor Cyan
$globalProps = "$env:USERPROFILE\.gradle\gradle.properties"
if (Test-Path $globalProps) {
    Get-Content $globalProps | ForEach-Object { Write-Host "  $_" }
} else {
    Write-Host "  [NOT FOUND] ~/.gradle/gradle.properties" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== BUILD.GRADLE (dependencies) ===" -ForegroundColor Cyan
$buildGradle = "$PSScriptRoot\build.gradle"
if (Test-Path $buildGradle) {
    Select-String -Path $buildGradle -Pattern "implementation|testImplementation|selenium|webdriver|junit|testng" |
        ForEach-Object { Write-Host "  $($_.Line.Trim())" }
} else {
    Write-Host "  [NOT FOUND] build.gradle" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== BROWSER VERSIONS ===" -ForegroundColor Cyan
$chromePaths = @(
    "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
)
$chromeFound = $false
foreach ($path in $chromePaths) {
    if (Test-Path $path) {
        $version = (Get-Item $path).VersionInfo.ProductVersion
        Write-Host "  Chrome: $version ($path)"
        $chromeFound = $true
        break
    }
}
if (-not $chromeFound) { Write-Host "  Chrome: [NOT FOUND]" -ForegroundColor Yellow }

$firefoxPath = "$env:ProgramFiles\Mozilla Firefox\firefox.exe"
if (Test-Path $firefoxPath) {
    $version = (Get-Item $firefoxPath).VersionInfo.ProductVersion
    Write-Host "  Firefox: $version"
} else {
    Write-Host "  Firefox: [NOT FOUND]" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== WEBDRIVER CACHE ===" -ForegroundColor Cyan
$wdmCache = "$env:USERPROFILE\.cache\selenium"
if (Test-Path $wdmCache) {
    Get-ChildItem $wdmCache -Recurse -File | Select-Object -First 10 |
        ForEach-Object { Write-Host "  $($_.FullName.Replace($wdmCache, ''))" }
} else {
    Write-Host "  [NOT FOUND] ~/.cache/selenium" -ForegroundColor Yellow
}

$wdmCache2 = "$env:USERPROFILE\.wdm"
if (Test-Path $wdmCache2) {
    Write-Host "  WebDriverManager cache found:"
    Get-ChildItem $wdmCache2 -Directory | ForEach-Object { Write-Host "    $($_.Name)" }
} else {
    Write-Host "  [NOT FOUND] ~/.wdm (WebDriverManager)" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== GRADLE DAEMON STATUS ===" -ForegroundColor Cyan
gradle --status 2>&1 | ForEach-Object { Write-Host "  $_" }
Write-Host ""

Write-Host "=== DISK SPACE ===" -ForegroundColor Cyan
Get-PSDrive -PSProvider FileSystem | Where-Object { $_.Name -eq "C" -or $_.Name -eq "D" } |
    ForEach-Object { Write-Host "  $($_.Name): $([math]::Round($_.Free/1GB, 2)) GB free / $([math]::Round(($_.Used+$_.Free)/1GB, 2)) GB total" }
Write-Host ""

Write-Host "=== ANTIVIRUS (Windows Defender) ===" -ForegroundColor Cyan
$defender = Get-MpComputerStatus -ErrorAction SilentlyContinue
if ($defender) {
    Write-Host "  Real-time protection: $($defender.RealTimeProtectionEnabled)"
    Write-Host "  Antivirus: $($defender.AntivirusEnabled)"
} else {
    Write-Host "  [Cannot query - may need admin or other AV]" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== RECENT BUILD TIMES ===" -ForegroundColor Cyan
$reportPath = "$PSScriptRoot\build\reports\profile"
if (Test-Path $reportPath) {
    Get-ChildItem $reportPath -File | Sort-Object LastWriteTime -Descending | Select-Object -First 3 |
        ForEach-Object { Write-Host "  $($_.Name) - $($_.LastWriteTime)" }
} else {
    Write-Host "  [NO PROFILE REPORTS] Run: gradle test --profile" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== DONE ===" -ForegroundColor Green
Write-Host "Copy all output above and send to assistant." -ForegroundColor Green