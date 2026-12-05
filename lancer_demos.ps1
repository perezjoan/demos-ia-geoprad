# Lance un petit serveur local pour les démos et ouvre le navigateur.
# Usage : clic droit > Exécuter avec PowerShell, ou : powershell -ExecutionPolicy Bypass -File lancer_demos.ps1
$port = 8000
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$candidates = @("python", "py", "$env:USERPROFILE\anaconda3\python.exe", "$env:USERPROFILE\miniconda3\python.exe")
$py = $null
foreach ($c in $candidates) {
    try { & $c -c "import http.server" 2>$null; if ($LASTEXITCODE -eq 0) { $py = $c; break } } catch {}
}
if (-not $py) {
    Write-Host "Python introuvable : ouvrez simplement index.html en double-cliquant, les démos marchent aussi sans serveur."
    Start-Process (Join-Path $here "index.html")
    exit
}
Write-Host "Serveur des démos sur http://localhost:$port  (fermez cette fenêtre ou Ctrl+C pour arrêter)"
$server = Start-Process -FilePath $py -ArgumentList "-m", "http.server", "$port", "--bind", "127.0.0.1", "--directory", "`"$here`"" -NoNewWindow -PassThru
Start-Sleep -Seconds 1
Start-Process "http://localhost:$port/index.html"
Wait-Process -Id $server.Id
