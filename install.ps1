# One-line installer for the handoff-pro skill on Windows (PowerShell).
#
#   irm https://raw.githubusercontent.com/tobidcoder/handoff-pro/main/install.ps1 | iex
#
# Copies skills\handoff-pro into the skills folder of every AI coding tool found on this computer:
# Claude Code, Codex, Cursor, OpenCode, Antigravity, Gemini CLI, GitHub Copilot and Windsurf.
$ErrorActionPreference = "Stop"

$Name = "handoff-pro"
$Repo = "tobidcoder/$Name"
$Tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("$Name-" + [System.Guid]::NewGuid())
New-Item -ItemType Directory -Path $Tmp | Out-Null

try {
  Write-Host "Downloading $Name..."
  $Zip = Join-Path $Tmp "repo.zip"
  Invoke-WebRequest -Uri "https://codeload.github.com/$Repo/zip/refs/heads/main" -OutFile $Zip -UseBasicParsing
  Expand-Archive -Path $Zip -DestinationPath $Tmp
  $Src = Get-ChildItem -Path $Tmp -Recurse -Directory | Where-Object { $_.FullName -like "*\skills\$Name" } | Select-Object -First 1
  if (-not $Src -or -not (Test-Path (Join-Path $Src.FullName "SKILL.md"))) { throw "Could not find skills\$Name\SKILL.md in the download." }

  $H = $HOME
  $Candidates = @(
    @("$H\.claude", "$H\.claude\skills"),
    @("$H\.codex", "$H\.codex\skills"),
    @("$H\.cursor", "$H\.cursor\skills"),
    @("$H\.config\opencode", "$H\.config\opencode\skills"),
    @("$H\.gemini\antigravity", "$H\.gemini\config\skills"),
    @("$H\.gemini", "$H\.gemini\skills"),
    @("$H\.copilot", "$H\.copilot\skills"),
    @("$H\.codeium\windsurf", "$H\.codeium\windsurf\skills")
  )
  $Targets = @()
  foreach ($c in $Candidates) { if (Test-Path $c[0]) { $Targets += $c[1] } }
  $Targets += "$H\.agents\skills"
  if ($Targets.Count -eq 1) { $Targets += "$H\.claude\skills" }

  foreach ($Dest in $Targets) {
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
    $Out = Join-Path $Dest $Name
    if (Test-Path $Out) { Remove-Item -Recurse -Force $Out }
    Copy-Item -Recurse -Path $Src.FullName -Destination $Out
    Write-Host "  installed to $Out"
  }
  Write-Host ""
  Write-Host "Done. Restart your AI tool, then ask it to use $Name."
  Write-Host "Free and open source: https://github.com/$Repo  (a star helps others find it)"
}
finally {
  Remove-Item -Recurse -Force $Tmp -ErrorAction SilentlyContinue
}
