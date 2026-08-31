if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Script ini butuh akses Administrator!"
    Write-Warning "Silakan buka PowerShell dengan opsi 'Run as Administrator' dan jalankan ulang perintah."
    Exit
}

Clear-Host

Write-Host " ████████╗██╗  ██╗    ██╗  ██╗ █████╗ ███████╗██╗  ██╗ " -ForegroundColor Cyan
Write-Host " ╚══██╔══╝╚██╗██╔╝    ██║  ██║██╔══██╗██╔════╝██║  ██║ " -ForegroundColor Cyan
Write-Host "    ██║    ╚███╔╝     ███████║███████║███████╗███████║ " -ForegroundColor Cyan
Write-Host "    ██║    ██╔██╗     ██╔══██║██╔══██║╚════██║██╔══██║ " -ForegroundColor Cyan
Write-Host "    ██║   ██╔╝ ██╗    ██║  ██║██║  ██║███████║██║  ██║ " -ForegroundColor Cyan
Write-Host "    ╚═╝   ╚═╝  ╚═╝    ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝ " -ForegroundColor Cyan
Write-Host ""
Write-Host "           --- AUTOMATION INSTALLATION ---             " -ForegroundColor Yellow
Write-Host ""
Write-Host "=======================================================" -ForegroundColor DarkGray
Write-Host " [1] Backup Driver ke Desktop"
Write-Host " [2] Keluar"
Write-Host "=======================================================" -ForegroundColor DarkGray
Write-Host ""

$pilihan = Read-Host "Pilih menu (1/2)"

if ($pilihan -eq '1') {
    $desktopPath = [Environment]::GetFolderPath("Desktop")
    $backupDir = Join-Path -Path $desktopPath -ChildPath "backup drivers"

    if (-not (Test-Path -Path $backupDir)) {
        New-Item -ItemType Directory -Path $backupDir | Out-Null
    }

    Write-Host "`n[+] Memulai proses backup ke: $backupDir" -ForegroundColor Cyan
    Write-Host "[+] Mengekstrak driver (Log ditampilkan di bawah)...`n" -ForegroundColor Yellow
    
    try {
        Export-WindowsDriver -Online -Destination $backupDir | Select-Object ClassName, ProviderName, Date, Version | Format-Table -AutoSize
        Write-Host "`n[+] Backup Selesai! Semua driver berhasil disalin ke folder $backupDir." -ForegroundColor Green
    } catch {
        Write-Host "`n[-] Terjadi kesalahan saat melakukan backup." -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
} else {
    Write-Host "Keluar dari program..." -ForegroundColor DarkGray
}