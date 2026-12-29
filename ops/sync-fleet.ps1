<#
.SYNOPSIS
  Syncs upstream aldifai-core engine updates into all Aldifai client/demo repos.
.DESCRIPTION
  Loops through your local client repos, ensures the `upstream` remote points to
  `aldrenvaldez41/aldifai-core`, pulls upstream/main (merge or cherry-pick), and
  pushes clean updates to `origin/main` so Cloudflare Git Auto-Deploy rebuilds
  every Worker automatically.
.EXAMPLE
  .\sync-fleet.ps1
  .\sync-fleet.ps1 -DryRun
#>
param(
  [string]$RootDir = "D:\ALDIFAI 2027",
  [string]$UpstreamUrl = "https://github.com/aldrenvaldez41/aldifai-core.git",
  [string[]]$Repos = @(
    "demo-solace-dental",
    "demo-smilehq-dental",
    "aldifai-web"
  ),
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"

Write-Host "`n=== Aldifai Fleet Upstream Sync ===" -ForegroundColor Cyan
Write-Host "Root:     $RootDir"
Write-Host "Upstream: $UpstreamUrl"
Write-Host "Repos:    $($Repos -join ', ')`n"

foreach ($repo in $Repos) {
  $repoPath = Join-Path $RootDir $repo
  if (-not (Test-Path (Join-Path $repoPath ".git"))) {
    Write-Warning "Skipping '$repo' — not cloned at $repoPath"
    continue
  }

  Write-Host ">>> Syncing $repo..." -ForegroundColor Yellow
  Push-Location $repoPath
  try {
    $status = git status --porcelain
    if ($status) {
      Write-Warning "Skipping '$repo' — working tree has uncommitted changes."
      continue
    }

    $hasUpstream = git remote | Where-Object { $_ -eq "upstream" }
    if (-not $hasUpstream) {
      git remote add upstream $UpstreamUrl
    }

    git fetch origin main
    git fetch upstream main
    git checkout main
    git pull --ff-only origin main

    if ($DryRun) {
      Write-Host "[DryRun] Would merge upstream/main into $repo and push origin/main." -ForegroundColor DarkGray
      continue
    }

    git merge upstream/main --no-edit
    if ($LASTEXITCODE -ne 0) {
      Write-Warning "Merge conflict in '$repo' (likely wrangler.jsonc). Resolve manually, commit, and push."
      continue
    }

    git push origin main
    Write-Host "✔ Synced & pushed $repo (Cloudflare Git Auto-Deploy triggered)." -ForegroundColor Green
  } finally {
    Pop-Location
  }
}

Write-Host "`n=== Fleet Sync Complete ===" -ForegroundColor Cyan
