if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Script ini butuh akses Administrator!"
    Write-Warning "Silakan buka PowerShell dengan opsi 'Run as Administrator' dan jalankan ulang perintah."
    Exit
}

Clear-Host

Write-Host "  _______  __  __   _   _    _    ____  _   _ " -ForegroundColor Cyan
Write-Host " |__   __| \ \/ /  | | | |  / \  / ___|| | | |" -ForegroundColor Cyan
Write-Host "    | |     \  /   | |_| | / _ \ \___ \| |_| |" -ForegroundColor Cyan
Write-Host "    | |     /  \   |  _  |/ ___ \ ___) |  _  |" -ForegroundColor Cyan
Write-Host "    |_|    /_/\_\  |_| |_/_/   \_\____/|_| |_|" -ForegroundColor Cyan
Write-Host ""
Write-Host "        --- Automation Installation ---       " -ForegroundColor Yellow
Write-Host ""

Write-Host "==============================================" -ForegroundColor DarkGray
Write-Host " [1] Backup Driver ke Desktop"
Write-Host " [2] Keluar"
Write-Host "==============================================" -ForegroundColor DarkGray
Write-Host ""

$pilihan = Read-Host "Pilih menu (1/2)"

if ($pilihan -eq '1') {
    $desktopPath = [Environment]::GetFolderPath("Desktop")
    $backupDir = Join-Path -Path $desktopPath -ChildPath "backup drivers"

    if (-not (Test-Path -Path $backupDir)) {
        New-Item -ItemType Directory -Path $backupDir | Out-Null
    }

    Write-Host "`nMemulai proses backup driver ke: $backupDir" -ForegroundColor Cyan
    Write-Host "Mohon tunggu, proses ini memakan waktu beberapa menit...`n" -ForegroundColor Yellow
    
    try {
        Export-WindowsDriver -Online -Destination $backupDir | Out-Null
        Write-Host "[+] Backup Selesai! Semua driver berhasil disalin ke folder." -ForegroundColor Green
    } catch {
        Write-Host "[-] Terjadi kesalahan saat melakukan backup." -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
} else {
    Write-Host "Keluar dari program..." -ForegroundColor DarkGray
}