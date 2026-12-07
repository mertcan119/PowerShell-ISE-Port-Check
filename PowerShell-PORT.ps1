# IP ve taramak istediginiz portu yazýnýz
$ip = "1.1.1.1"
$port = 443

while ($true) {
    try {
        # TCP baglantisi test et
        $tcpClient = New-Object System.Net.Sockets.TcpClient
        $tcpClient.Connect($ip, $port)

        # Baglanti basari ise mesaj gonder
        Write-Host "[$(Get-Date)] ${ip}:${port} portuna erisim var" -ForegroundColor Green
        
        # TCP baglantisinini kapat
        $tcpClient.Close()
    }
    catch {
        # Baglanti basarisiz olursa mesaj gonder
        Write-Host "[$(Get-Date)] ${ip}:${port} portuna erisim yok!. Hata: $_" -ForegroundColor Red
    }

    # 1 saniye bekle
    Start-Sleep -Seconds 1
}