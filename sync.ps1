$file = "C:\Users\Ahmed Saber\Documents\ai-office\status.json"
$url  = "https://ai-office-3d-741c7-default-rtdb.firebaseio.com/office.json"
$last = ""

Write-Host "Watching status.json and syncing live to Firebase... (Keep this window open)" -ForegroundColor Green

while ($true) {
    try {
        $content = Get-Content -Path $file -Raw -Encoding UTF8
        if ($content -and $content -ne $last) {
            Invoke-RestMethod -Uri $url -Method Put -Body $content -ContentType "application/json; charset=utf-8" | Out-Null
            $last = $content
            Write-Host "[$(Get-Date -Format 'HH:mm:ss')] Synced live to Firebase!" -ForegroundColor Cyan
        }
    } catch {
        Write-Host "[$(Get-Date -Format 'HH:mm:ss')] Error: $_" -ForegroundColor Red
    }
    Start-Sleep -Seconds 1
}