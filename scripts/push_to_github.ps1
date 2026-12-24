# Create a GitHub repository and push the current repo to it
param(
    [Parameter(Mandatory = $true)][string]$Username,
    [string]$RepoName = "gitTraining",
    [string]$Token = "",
    [switch]$Private
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$headers = @{ "User-Agent" = "git-training-push"; "Accept" = "application/vnd.github+json" }
if ($Token) { $headers["Authorization"] = "Bearer $Token" }

$api = "https://api.github.com/user/repos"
$body = @{ name = $RepoName; private = [bool]$Private; auto_init = $false } | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri $api -Method Post -Headers $headers -Body $body -ContentType "application/json"
    Write-Host "Created remote repo: $($response.html_url)" -ForegroundColor Green
} catch {
    if ($_.Exception.Response.StatusCode.value__ -eq 422) {
        Write-Host "Remote repo $RepoName already exists; pushing to it." -ForegroundColor Yellow
    } else {
        throw
    }
}

$cleanRemote = "https://github.com/$Username/$RepoName.git"
git remote remove origin 2>$null
git remote add origin $cleanRemote
git branch -M main

if ($Token) {
    # Push with an ephemeral authenticated URL so the token is not stored in .git/config
    $authRemote = "https://x-access-token:$Token@github.com/$Username/$RepoName.git"
    git push -u $authRemote main
} else {
    git push -u origin main
}

Write-Host "Push finished: $cleanRemote" -ForegroundColor Green
