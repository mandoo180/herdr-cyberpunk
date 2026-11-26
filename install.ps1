# Copies this layout into the Herdr app's home ($env:HERDR_APP_HOME, else ~\.config\herdr-app).
# Touches only layouts\cyberpunk.json, layouts\cyberpunk.svg, themes\cyberpunk.json and
# mods\cyberpunk\. The mod goes first and the layout last, so the layout never names a
# missing mod. It never switches the window.
$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$appHome = if ($env:HERDR_APP_HOME) { $env:HERDR_APP_HOME } else { Join-Path $env:USERPROFILE '.config\herdr-app' }
if (-not (Test-Path (Join-Path $appHome 'AGENTS.md'))) {
  throw "Herdr app home not found: $appHome (start Herdr once, or set HERDR_APP_HOME)"
}
foreach ($d in 'mods\cyberpunk', 'themes', 'layouts') {
  New-Item -ItemType Directory -Force -Path (Join-Path $appHome $d) | Out-Null
}
Copy-Item -Recurse -Force (Join-Path $src 'mods\cyberpunk\*') (Join-Path $appHome 'mods\cyberpunk')
Copy-Item -Force (Join-Path $src 'themes\cyberpunk.json') (Join-Path $appHome 'themes\cyberpunk.json')
Copy-Item -Force (Join-Path $src 'layouts\cyberpunk.svg') (Join-Path $appHome 'layouts\cyberpunk.svg')
Copy-Item -Force (Join-Path $src 'layouts\cyberpunk.json') (Join-Path $appHome 'layouts\cyberpunk.json')
if (Get-Command herdr-app -ErrorAction SilentlyContinue) {
  # herdr-app is a GUI program on Windows: piping its output makes PowerShell wait for it.
  # Windows PowerShell turns a native program's stderr into errors; read it as text instead.
  $mod = Join-Path $appHome 'mods\cyberpunk'
  $ErrorActionPreference = 'Continue'
  $out = (& herdr-app check $mod 2>&1 | ForEach-Object { "$_" } | Out-String).Trim()
  $code = $LASTEXITCODE
  $ErrorActionPreference = 'Stop'
  $out
  if ($out -match 'headless') {
    "Check skipped: no desktop session here (for example over ssh). Run it in a Herdr terminal: herdr-app check `"$mod`""
  } elseif ($code -ne 0) {
    exit $code
  }
}
"Installed into $appHome. Pick 'cyberpunk' in Settings > Look > Layout."
