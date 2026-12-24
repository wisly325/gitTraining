# Recreate the initial gitTraining repo of the EduCoder Git training
param([string]$Path = (Join-Path $env:TEMP "gitTraining"))

$ErrorActionPreference = "Stop"
if (Test-Path $Path) { Remove-Item -Recurse -Force $Path }
New-Item -ItemType Directory -Path $Path | Out-Null
Set-Location $Path

git init -b master | Out-Null
git config user.name "Training User"
git config user.email "training@example.com"

"helloGit1" | Set-Content -Encoding ascii "helloGit1"
git add .
git commit -m "Commit 1: add helloGit1" | Out-Null

"helloGit2" | Set-Content -Encoding ascii "helloGit2"
git add .
git commit -m "Commit 2: add helloGit2" | Out-Null

"helloGit3" | Set-Content -Encoding ascii "helloGit3"
git add .
git commit -m "Commit 3: add helloGit3" | Out-Null

Write-Host "Initial repo created: $Path" -ForegroundColor Green
Write-Host "Commit history:" -ForegroundColor Cyan
git log --oneline
Write-Host ""
Write-Host "Try the 4 tasks in order:" -ForegroundColor Cyan
Write-Host '  1) git revert HEAD'
Write-Host '  2) git reset --hard HEAD~2'
Write-Host '  3) "wrong content" | Set-Content helloGit; git checkout -- helloGit'
Write-Host '  4) git rm --cached helloGit'
