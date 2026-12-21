# Installs the "Paper Mario Sticker Star TTYD style" pack (or any pack laid out like it) into Zakuro's mods folder:
# its MODS\romfs folder becomes the game file mod, its Texture Pack\00040000000A5F00 folder the texture pack.
# No mod comes with this repo: download the pack yourself from its author's page.
#   powershell -ExecutionPolicy Bypass -File install-ttyd-pack.ps1 "C:\path\to\paper_mario_sticker_star_ttyd_style.zip"
# Both parts can be turned off in the game: hold X (or press F2), Remaster tab, Texture pack / Mod: TTYD-style pack.
param([Parameter(Mandatory = $true)][string]$Zip)
$ErrorActionPreference = 'Stop'
$id = '00040000000A5F00'
# portable mode (a portable folder or portable.txt next to zakuro.exe) keeps the mods there too
$data = $env:APPDATA
if ((Test-Path (Join-Path $PSScriptRoot 'portable') -PathType Container) -or (Test-Path (Join-Path $PSScriptRoot 'portable.txt'))) {
    $data = Join-Path $PSScriptRoot 'portable'
}
$mods = Join-Path $data "zakuro\mods\$id"
$temp = Join-Path $env:TEMP "sticker-star-pack-$PID"
New-Item -ItemType Directory -Force $temp | Out-Null
try {
    Write-Output "Unpacking $Zip ..."
    # Windows' own tar unpacks zips (another tar first on PATH, like Git's, does not)
    & (Join-Path $env:SystemRoot "System32\tar.exe") -xf $Zip -C $temp
    $romfs = Get-ChildItem $temp -Directory -Recurse | Where-Object { $_.Name -eq 'romfs' } | Select-Object -First 1
    $textures = Get-ChildItem $temp -Directory -Recurse | Where-Object { $_.Name -eq $id } | Select-Object -First 1
    if (-not $romfs -and -not $textures) { throw "No romfs folder and no $id texture folder in that zip." }
    if ($romfs) {
        # its own pack, so the game's menu can turn it on and off apart from other mods
        $dest = Join-Path $mods 'packs\ttyd\romfs'
        Remove-Item (Join-Path $mods 'romfs') -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item $dest -Recurse -Force -ErrorAction SilentlyContinue
        New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
        Copy-Item $romfs.FullName $dest -Recurse
        # it carries the Royal Sticker boss defense file: when that's installed as its own pack, it's left to it
        $boss = Join-Path $mods 'packs\boss-defense\romfs\Data\kdm_battle.bin'
        $same = Join-Path $dest 'Data\kdm_battle.bin'
        if ((Test-Path $boss) -and (Test-Path $same) -and ((Get-FileHash $boss).Hash -eq (Get-FileHash $same).Hash)) { Remove-Item $same }
        $list = Join-Path $mods 'packs-on.txt'
        if (-not (Test-Path $list)) { Set-Content -Path $list -Value @('ttyd', 'boss-defense') -Encoding ascii }
        Write-Output ("Game file mod installed: " + (Get-ChildItem $dest -File -Recurse | Measure-Object).Count + " files")
    }
    if ($textures) {
        $dest = Join-Path $mods 'textures'
        Remove-Item $dest -Recurse -Force -ErrorAction SilentlyContinue
        Copy-Item $textures.FullName $dest -Recurse
        Write-Output ("Texture pack installed: " + (Get-ChildItem $dest -Filter *.png -Recurse | Measure-Object).Count + " pictures")
    }
} finally {
    Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue
}
