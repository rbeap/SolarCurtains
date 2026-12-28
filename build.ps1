# Builds Solar Curtains (shader bundle + plugin) and installs it into KSP.
#
#   .\build.ps1                      build everything and install
#   .\build.ps1 -SkipShaders         plugin only (fast, when only .cs files changed)
#   .\build.ps1 -NoInstall           build only, leave the game alone
#   .\build.ps1 -UpdateConfigs       overwrite every planet config in the game, even ones you edited there
param(
    [string]$KSPRoot = "D:\SteamLibrary\steamapps\common\Kerbal Space Program",
    [string]$GameDataPath = "",
    [string]$UnityExe = "C:\Program Files\Unity\Hub\Editor\2019.4.18f1\Editor\Unity.exe",
    [switch]$SkipShaders,
    [switch]$NoInstall,
    [switch]$UpdateConfigs
)

$ErrorActionPreference = "Stop"
if (-not $GameDataPath) { $GameDataPath = Join-Path $KSPRoot "GameData" }

$root      = $PSScriptRoot
$unityProj = Join-Path $root "Unity"
$plugin    = Join-Path $root "Plugin"
$modSrc    = Join-Path (Join-Path $root "GameData") "SolarCurtains"
$modDst    = Join-Path $GameDataPath "SolarCurtains"
$oldName   = "RealisticVolumetricAurorae"
$bundleOut = Join-Path (Join-Path $unityProj "AssetBundles") "solarcurtains_shaders"
$dllOut    = Join-Path (Join-Path (Join-Path $plugin "bin") "Release") "SolarCurtains.dll"
$unityLog  = Join-Path $root "build_shaders.log"

function Fail([string]$message) {
    Write-Host ""
    Write-Host "BUILD FAILED: $message" -ForegroundColor Red
    exit 1
}

function Copy-To([string]$file, [string]$folder) {
    New-Item -ItemType Directory -Force -Path $folder | Out-Null
    Copy-Item -LiteralPath $file -Destination $folder -Force
}

# Configs used to start with RVA_AURORA. The file dates stay, they tell which side was edited last.
function Update-NodeName([string]$folder) {
    $changed = 0
    if (Test-Path -LiteralPath $folder) {
        foreach ($cfg in Get-ChildItem -LiteralPath $folder -Recurse -File -Filter "*.cfg") {
            $text = [IO.File]::ReadAllText($cfg.FullName)
            $new  = $text -creplace "\bRVA_AURORA\b", "SOLARCURTAINS"
            if ($new -ceq $text) { continue }
            $date = $cfg.LastWriteTimeUtc
            [IO.File]::WriteAllText($cfg.FullName, $new)
            [IO.File]::SetLastWriteTimeUtc($cfg.FullName, $date)
            $changed++
        }
    }
    if ($changed -gt 0) { Write-Host "      $changed configs now use SOLARCURTAINS in $folder" }
}

if (-not $NoInstall) {
    if (-not (Test-Path -LiteralPath $GameDataPath)) { Fail "GameData not found: $GameDataPath" }
    if (Get-Process -Name "KSP_x64" -ErrorAction SilentlyContinue) { Fail "KSP is running. Close it first." }
}

# ---- 0. the mod used to be called RealisticVolumetricAurorae: rename what is still there
$modSrcOld = Join-Path (Join-Path $root "GameData") $oldName
$modDstOld = Join-Path $GameDataPath $oldName
if ((Test-Path -LiteralPath $modSrcOld) -and (Test-Path -LiteralPath $modSrc)) { Fail "both of these exist, delete the first: $modSrcOld and $modSrc" }
if (-not $NoInstall -and (Test-Path -LiteralPath $modDstOld) -and (Test-Path -LiteralPath $modDst)) {
    Fail "the game has the mod twice. Delete this folder: $modDstOld"
}
if (Test-Path -LiteralPath $modSrcOld) { Rename-Item -LiteralPath $modSrcOld -NewName "SolarCurtains" }
if (-not (Test-Path -LiteralPath $modSrc)) { Fail "mod folder missing: $modSrc" }
foreach ($rest in "Plugins\$oldName.dll", "$oldName.version", "Bundles\rva_shaders", "Bundles\rva_shaders.manifest") {
    $path = Join-Path $modSrc $rest
    if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Force }
}
Update-NodeName (Join-Path $modSrc "Configs")

# ---- 1. shader bundle
if ($SkipShaders) {
    Write-Host "[1/3] Shaders skipped"
} else {
    Write-Host "[1/3] Building shaders (can take a few minutes)..." -ForegroundColor Cyan
    if (-not (Test-Path -LiteralPath $UnityExe)) { Fail "Unity 2019.4.18f1 not found: $UnityExe" }
    if (Get-Process -Name "Unity" -ErrorAction SilentlyContinue) {
        Write-Warning "Unity is open. If the build fails, close the aurora project and try again."
    }

    # Delete the old one first, so a failed build can't pass off the previous bundle as new.
    # The .manifest has to go too: with it Unity thinks the bundle is up to date and writes nothing.
    foreach ($old in $bundleOut, "$bundleOut.manifest") {
        if (Test-Path -LiteralPath $old) { Remove-Item -LiteralPath $old -Force }
    }
    $unityArgs = "-batchmode -quit -projectPath `"$unityProj`" -executeMethod BuildRVABundle.Build -logFile `"$unityLog`""
    $p = Start-Process -FilePath $UnityExe -ArgumentList $unityArgs -Wait -PassThru

    if (-not (Test-Path -LiteralPath $bundleOut)) {
        if (Test-Path -LiteralPath $unityLog) {
            Select-String -LiteralPath $unityLog -Pattern "error", "BuildRVABundle" |
                Select-Object -Last 15 | ForEach-Object { Write-Host "  $($_.Line)" -ForegroundColor DarkYellow }
        }
        Fail "Unity did not produce the bundle (exit code $($p.ExitCode)). Full log: $unityLog"
    }
    # Unity still writes a bundle when a shader has errors, it would just be pink in game.
    if (Select-String -LiteralPath $unityLog -Pattern "Shader error in" -Quiet) {
        Select-String -LiteralPath $unityLog -Pattern "Shader error in" |
            Select-Object -First 10 | ForEach-Object { Write-Host "  $($_.Line)" -ForegroundColor DarkYellow }
        Fail "a shader has errors. Full log: $unityLog"
    }
    Copy-To $bundleOut (Join-Path $modSrc "Bundles")
    Write-Host "      done" -ForegroundColor Green
}

# ---- 2. plugin
Write-Host "[2/3] Building plugin..." -ForegroundColor Cyan
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) { Fail "dotnet not found. Install the .NET SDK." }
& dotnet build (Join-Path $plugin "SolarCurtains.csproj") -c Release --nologo -v minimal
if ($LASTEXITCODE -ne 0) { Fail "the plugin did not compile, see the errors above" }
if (-not (Test-Path -LiteralPath $dllOut)) { Fail "plugin DLL missing: $dllOut" }
Copy-To $dllOut (Join-Path $modSrc "Plugins")
Write-Host "      done" -ForegroundColor Green

# ---- 3. install
if ($NoInstall) {
    Write-Host "[3/3] Install skipped. The finished mod is in $modSrc"
} else {
    Write-Host "[3/3] Installing to $modDst" -ForegroundColor Cyan
    if (Test-Path -LiteralPath $modDstOld) {
        # Renaming in place keeps your settings and your edited configs.
        Rename-Item -LiteralPath $modDstOld -NewName "SolarCurtains"
        foreach ($rest in "Plugins", "$oldName.version") {
            $path = Join-Path $modDst $rest
            if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Recurse -Force }
        }
        Write-Host "      renamed the old $oldName folder in the game"
    }
    Update-NodeName (Join-Path $modDst "Configs")
    if (Test-Path -LiteralPath (Join-Path (Join-Path $modSrc "Bundles") "solarcurtains_shaders")) {
        foreach ($rest in "Bundles\rva_shaders", "Bundles\rva_shaders.manifest") {
            $path = Join-Path $modDst $rest
            if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Force }
        }
    }
    $srcRoot = (Get-Item -LiteralPath $modSrc).FullName
    $kept = 0
    $updated = 0
    foreach ($file in Get-ChildItem -LiteralPath $srcRoot -Recurse -File) {
        $relative = $file.FullName.Substring($srcRoot.Length + 1)
        $target   = Join-Path $modDst $relative
        $top      = ($relative -split "[\\/]")[0]
        if (Test-Path -LiteralPath $target) {
            # Your in-game settings are never touched, and configs only when asked.
            if ($top -eq "PluginData") { continue }
            if ($top -eq "Configs" -and -not $UpdateConfigs) {
                # Whichever side was saved last wins. The replaced one stays next to it as .bak
                $inGame = Get-Item -LiteralPath $target
                $newer  = ($file.LastWriteTimeUtc - $inGame.LastWriteTimeUtc).TotalSeconds
                if ($newer -lt -2) { $kept++ }
                if ($newer -le 2) { continue }
                Copy-Item -LiteralPath $target -Destination "$target.bak" -Force
                $updated++
            }
        }
        Copy-To $file.FullName (Split-Path -Parent $target)
    }
    if ($kept -gt 0) { Write-Host "      kept $kept planet configs that you edited in the game" }
    if ($updated -gt 0) { Write-Host "      updated $updated planet configs (old ones saved as .bak)" }
    Write-Host "      done" -ForegroundColor Green
}

Write-Host ""
Write-Host "All done." -ForegroundColor Green
