# Installs a Sticker Star game file mod (a zip, 7z or rar with a romfs folder in it) as its own pack in Zakuro's
# mods folder, so it can be turned on and off by itself in the game (hold X or press F2, Remaster tab, the Mod: rows).
# No mod comes with this repo: download each one yourself from its author's page.
#   powershell -ExecutionPolicy Bypass -File install-mod.ps1 <archive> <pack name>
# Pack names the menu knows:
#   ttyd                the TTYD-style pack's game files   (install-ttyd-pack.ps1 does this one, pictures too)
#   boss-defense        Royal Sticker Boss Defense Mod
#   skippable-dialogue  Skippable Dialogue mod
#   skip-intro          the Skip Intro mod
# Any other name works too; such a pack is always used while it's installed.
param([Parameter(Mandatory = $true)][string]$Archive, [Parameter(Mandatory = $true)][string]$Name)
$ErrorActionPreference = 'Stop'
$id = '00040000000A5F00'
# portable mode (a portable folder or portable.txt next to zakuro.exe) keeps the mods there too
$data = $env:APPDATA
if ((Test-Path (Join-Path $PSScriptRoot 'portable') -PathType Container) -or (Test-Path (Join-Path $PSScriptRoot 'portable.txt'))) {
    $data = Join-Path $PSScriptRoot 'portable'
}
$mods = Join-Path $data "zakuro\mods\$id"
$packs = Join-Path $mods 'packs'
New-Item -ItemType Directory -Force $packs | Out-Null

# a game file mod installed the old way (loose in the mods folder) becomes the ttyd pack
$loose = Join-Path $mods 'romfs'
if ((Test-Path $loose) -and -not (Test-Path (Join-Path $packs 'ttyd'))) {
    New-Item -ItemType Directory -Force (Join-Path $packs 'ttyd') | Out-Null
    Move-Item $loose (Join-Path $packs 'ttyd\romfs')
    Write-Output "Your installed game file mod is now the 'ttyd' pack."
}

$temp = Join-Path $env:TEMP "sticker-star-mod-$PID"
New-Item -ItemType Directory -Force $temp | Out-Null
try {
    Write-Output "Unpacking $Archive ..."
    # Windows' own tar unpacks zip, 7z and rar (another tar first on PATH, like Git's, does not)
    & (Join-Path $env:SystemRoot "System32\tar.exe") -xf $Archive -C $temp
    $romfs = Get-ChildItem $temp -Directory -Recurse | Where-Object { $_.Name -eq 'romfs' } | Select-Object -First 1
    if (-not $romfs) { throw "No romfs folder in that archive." }
    $dest = Join-Path $packs "$Name\romfs"
    Remove-Item (Join-Path $packs $Name) -Recurse -Force -ErrorAction SilentlyContinue
    New-Item -ItemType Directory -Force (Join-Path $packs $Name) | Out-Null
    Copy-Item $romfs.FullName $dest -Recurse
    Write-Output ("Installed the '$Name' pack: " + (Get-ChildItem $dest -File -Recurse | Measure-Object).Count + " files")

    # the TTYD pack carries the same boss defense file: left to the boss-defense pack so each has its own switch
    if ($Name -eq 'boss-defense') {
        $theirs = Join-Path $packs 'ttyd\romfs\Data\kdm_battle.bin'
        $ours = Join-Path $dest 'Data\kdm_battle.bin'
        if ((Test-Path $theirs) -and (Test-Path $ours) -and ((Get-FileHash $theirs).Hash -eq (Get-FileHash $ours).Hash)) {
            Remove-Item $theirs
            Write-Output "The TTYD pack's copy of the boss defense file now belongs to the boss-defense pack."
        }
    }
} finally {
    Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue
}

# till the game's started once, the packs used are the ones on by default
$list = Join-Path $mods 'packs-on.txt'
if (-not (Test-Path $list)) {
    $default = @('ttyd', 'boss-defense') | Where-Object { Test-Path (Join-Path $packs $_) }
    Set-Content -Path $list -Value $default -Encoding ascii
}
Write-Output "Done. Turn it on or off in the game: hold X (or F2), Remaster tab. It takes effect from the next start."
