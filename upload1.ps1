# PowerShell | gui.ps1 | Czyste GUI w konsoli
Clear-Host

# Ukrycie kursora, żeby nie migał podczas animacji
[Console]::CursorVisible = $false

# Nagłówek
Write-Host ""
Write-Host "  ========================================" -ForegroundColor DarkMagenta
Write-Host "    S C A N N E R" -ForegroundColor Magenta
Write-Host "  ========================================" -ForegroundColor DarkMagenta
Write-Host ""
Write-Host "    Made with <3 By Alex" -ForegroundColor DarkGray
Write-Host "         version 1.0" -ForegroundColor DarkGray
Write-Host ""
Write-Host ""
Write-Host " Searching for problems..." -ForegroundColor Cyan
Write-Host ""

$totalSteps = 30
$barLength = 40

for ($i = 0; $i -le $totalSteps; $i++) {
    $percent = [math]::Round(($i / $totalSteps) * 100)
    $filledLength = [math]::Floor(($i / $totalSteps) * $barLength)
    
    $bar = ("█" * $filledLength).PadRight($barLength, "░")
    
    # Kolor paska
    if ($percent -lt 33) { $color = "Blue" }
    elseif ($percent -lt 66) { $color = "DarkMagenta" }
    else { $color = "Magenta" }

    # \r cofa kursor, nadpisuje pasek w miejscu
    Write-Host "`r  [" -NoNewline
    Write-Host $bar -NoNewline -ForegroundColor $color
    Write-Host "] $percent%" -NoNewline
    
    Start-Sleep -Milliseconds 100
}

Write-Host ""
Write-Host ""
Write-Host " DONE: Nothing found, OK" -ForegroundColor Green

# Przywrócenie kursora
[Console]::CursorVisible = $true