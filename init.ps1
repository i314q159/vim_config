$targetBase = "$HOME\vimfiles\pack\foo\start"

$repos = @(
    "https://github.com/nda-cunh/vim9-autopairs"
    
)

if (-not (Test-Path $targetBase)) {
    New-Item -ItemType Directory -Path $targetBase -Force | Out-Null
}

foreach ($repo in $repos) {
    $repoName = Split-Path $repo -Leaf
    if ($repoName -like '*.git') {
        $repoName = $repoName -replace '\.git$', ''
    }
    $targetPath = Join-Path $targetBase $repoName

    Write-Host "Cloning $repo into $targetPath ..."
    git clone --depth 1 $repo $targetPath
}
