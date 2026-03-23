# ═══════════════════════════════════════════════════════════════
# VirtoStick — COMPLETE FIX SCRIPT (resolves all 354 errors)
# Run from project root:
#   cd "M:\Projects ,Clubs and Special Team\My Projects\project _M"
#   .\fix_all_errors.ps1
# ═══════════════════════════════════════════════════════════════

$ProjectRoot = $PSScriptRoot   # folder where this script sits (project root)
$LibDir      = Join-Path $ProjectRoot "lib"
$TestDir     = Join-Path $ProjectRoot "test"

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     VirtoStick — Fixing All 354 Errors               ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# ── STEP 1: Fix pubspec.yaml package name ──────────────────────
Write-Host "STEP 1: Fixing pubspec.yaml (name: virtostick → name: virtual_joystick)" -ForegroundColor Yellow
$pubspecPath = Join-Path $ProjectRoot "pubspec.yaml"
if (Test-Path $pubspecPath) {
    $content = Get-Content $pubspecPath -Raw
    if ($content -match "^name: virtostick") {
        $content = $content -replace "^name: virtostick", "name: virtual_joystick"
        Set-Content $pubspecPath $content -NoNewline
        Write-Host "  ✅ pubspec.yaml fixed" -ForegroundColor Green
    } elseif ($content -match "^name: virtual_joystick") {
        Write-Host "  ✅ pubspec.yaml already correct" -ForegroundColor Green
    } else {
        Write-Host "  ⚠️  Could not find 'name:' line — fix manually" -ForegroundColor Red
    }
} else {
    Write-Host "  ❌ pubspec.yaml not found at $pubspecPath" -ForegroundColor Red
}

# ── STEP 2: Delete stale lib/notifier/ folder ─────────────────
Write-Host ""
Write-Host "STEP 2: Removing stale lib/notifier/ folder" -ForegroundColor Yellow
$notifierPath = Join-Path $LibDir "notifier"
if (Test-Path $notifierPath) {
    Remove-Item $notifierPath -Recurse -Force
    Write-Host "  ✅ lib/notifier/ deleted" -ForegroundColor Green
} else {
    Write-Host "  ✅ lib/notifier/ already gone" -ForegroundColor Green
}

# ── STEP 3: Copy all fixed source files ───────────────────────
Write-Host ""
Write-Host "STEP 3: Copying fixed source files" -ForegroundColor Yellow

# SOURCE: folder where you extracted the zip / outputs
# CHANGE this path to wherever you downloaded the output files
$SourceRoot = Read-Host "  Enter path to downloaded virtostick output folder (e.g. C:\Users\Parker\Downloads\virtostick)"
$SourceRoot = $SourceRoot.Trim().Trim('"')

if (-not (Test-Path $SourceRoot)) {
    Write-Host "  ❌ Source folder not found: $SourceRoot" -ForegroundColor Red
    Write-Host "     Re-run and enter the correct path." -ForegroundColor Red
    exit 1
}

# Copy lib/ tree
$srcLib = Join-Path $SourceRoot "lib"
if (Test-Path $srcLib) {
    Copy-Item -Path "$srcLib\*" -Destination $LibDir -Recurse -Force
    Write-Host "  ✅ lib/ copied" -ForegroundColor Green
} else {
    Write-Host "  ⚠️  No lib/ found in source folder" -ForegroundColor Red
}

# Copy test/ tree
$srcTest = Join-Path $SourceRoot "test"
if (Test-Path $srcTest) {
    Copy-Item -Path "$srcTest\*" -Destination $TestDir -Recurse -Force
    Write-Host "  ✅ test/ copied" -ForegroundColor Green
}

# Copy android/
$srcAndroid = Join-Path $SourceRoot "android"
$dstAndroid = Join-Path $ProjectRoot "android"
if (Test-Path $srcAndroid) {
    Copy-Item -Path "$srcAndroid\*" -Destination $dstAndroid -Recurse -Force
    Write-Host "  ✅ android/ copied" -ForegroundColor Green
}

# Copy pubspec.yaml (already fixed above, but overwrite with source version is fine)
$srcPubspec = Join-Path $SourceRoot "pubspec.yaml"
if (Test-Path $srcPubspec) {
    Copy-Item -Path $srcPubspec -Destination $ProjectRoot -Force
    Write-Host "  ✅ pubspec.yaml copied" -ForegroundColor Green
}

# ── STEP 4: Purge all stale generated files ───────────────────
Write-Host ""
Write-Host "STEP 4: Deleting stale generated files (.g.dart, .freezed.dart)" -ForegroundColor Yellow
$generated = Get-ChildItem -Path $LibDir -Recurse -Include "*.g.dart","*.freezed.dart" -ErrorAction SilentlyContinue
foreach ($f in $generated) {
    Remove-Item $f.FullName -Force
}
Write-Host "  ✅ Deleted $($generated.Count) generated files" -ForegroundColor Green

# ── STEP 5: Create required asset directories ─────────────────
Write-Host ""
Write-Host "STEP 5: Creating asset directories" -ForegroundColor Yellow
$assetDirs = @("assets\fonts","assets\images","assets\animations","assets\boards","assets\icons")
foreach ($d in $assetDirs) {
    $fullPath = Join-Path $ProjectRoot $d
    if (-not (Test-Path $fullPath)) {
        New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
        Write-Host "  ✅ Created $d" -ForegroundColor Green
    }
}

# ── STEP 6: flutter pub get ───────────────────────────────────
Write-Host ""
Write-Host "STEP 6: Running flutter pub get..." -ForegroundColor Yellow
Set-Location $ProjectRoot
flutter pub get
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✅ flutter pub get succeeded" -ForegroundColor Green
} else {
    Write-Host "  ❌ flutter pub get failed — check output above" -ForegroundColor Red
    exit 1
}

# ── STEP 7: build_runner ──────────────────────────────────────
Write-Host ""
Write-Host "STEP 7: Running build_runner (generates .g.dart + .freezed.dart)..." -ForegroundColor Yellow
dart run build_runner build --delete-conflicting-outputs
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✅ build_runner succeeded" -ForegroundColor Green
} else {
    Write-Host "  ❌ build_runner failed — check output above" -ForegroundColor Red
    exit 1
}

# ── DONE ──────────────────────────────────────────────────────
Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║  ALL FIXES APPLIED — run:  flutter run              ║" -ForegroundColor Green
Write-Host "╚══════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "If VS Code still shows red, press Ctrl+Shift+P → 'Dart: Restart Analysis Server'" -ForegroundColor Cyan