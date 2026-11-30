$Host.UI.RawUI.WindowTitle = "MediCare Cloudflare Tunnel Launcher"
Write-Host "Dang khoi dong dich vu Python AI (8000), Spring Boot (8080), Web Frontend (4173) va Cloudflare Tunnel..."

Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd D:\DATN\AI; py app.py"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd D:\DATN\backend; .\mvnw.cmd spring-boot:run"
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd D:\DATN\frontend; npm run preview"

Start-Sleep -Seconds 5
Write-Host ""
Write-Host "Cho lay link HTTPS .trycloudflare.com mien phi ben duoi (giu cua so nay mo khi su dung):"
$cf = "C:\Program Files (x86)\cloudflared\cloudflared.exe"
if (-not (Test-Path $cf)) { $cf = "cloudflared" }
& $cf tunnel --url http://127.0.0.1:4173
