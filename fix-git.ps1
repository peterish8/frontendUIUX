
# fix-git.ps1
# Removes .git folders from all sub-repos so they can be committed
# as plain files to the outer FrontendLib repo

$targetDir = "C:\Users\nithy\Desktop\FrontendLib"
$sep = "=" * 50

Write-Host $sep -ForegroundColor Magenta
Write-Host "  Fixing embedded git repos..." -ForegroundColor Magenta
Write-Host $sep -ForegroundColor Magenta
Write-Host ""

$count = 0
Get-ChildItem -Path $targetDir -Directory | ForEach-Object {
    $gitPath = Join-Path $_.FullName ".git"
    if (Test-Path $gitPath) {
        Write-Host "Removing .git from: $($_.Name)" -ForegroundColor Cyan
        Remove-Item -Recurse -Force $gitPath
        $count++
    }
}

Write-Host ""
Write-Host $sep -ForegroundColor Magenta
Write-Host "  Done! Removed .git from $count folders." -ForegroundColor Green
Write-Host "  Now run:" -ForegroundColor White
Write-Host "    git rm -r --cached ." -ForegroundColor Yellow
Write-Host "    git add ." -ForegroundColor Yellow
Write-Host "    git commit -m 'Add all 70 frontend libraries'" -ForegroundColor Yellow
Write-Host "    git push -u origin main" -ForegroundColor Yellow
Write-Host $sep -ForegroundColor Magenta
