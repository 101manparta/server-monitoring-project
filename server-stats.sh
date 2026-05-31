#!/bin/bash

# ====================================================================
# Proyek: Skrip Analisis Kinerja Server + Visualisasi Grafik ASCII
# Standar: DevOps Enterprise - Portofolio Ready
# ====================================================================

# Fungsi untuk membuat grafik batang visual
peta_grafik() {
    local persen_bulat=$(printf "%.0f" "$1")
    local balok=$(( persen_bulat / 10 ))
    local sisa=$(( 10 - balok ))
    
    printf "["
    for ((i=0; i<balok; i++)); do printf "■"; done
    for ((i=0; i<sisa; i++)); do printf "□"; done
    printf "] $persen_bulat%%"
}

echo "================================================================="
echo "          📊 LAPORAN KINERJA SERVER (VISUAL MONITORING)          "
echo "================================================================="
echo "Tanggal & Waktu : $(date)"
echo "Versi OS        : $(cat /etc/os-release | grep -w "PRETTY_NAME" | cut -d= -f2 | tr -d '"')"
echo "Waktu Aktif (Up): $(uptime -p)"
echo "Load Average    : $(uptime | awk -F'load average:' '{ print $2 }')"
echo "================================================================="

echo ""
echo "▶ 1. PENGGUNAAN CPU TOTAL"
cpu_idle=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/")
cpu_used=$(echo "100 - $cpu_idle" | bc)
printf "Status Visual CPU: "
peta_grafik "$cpu_used"
echo ""

echo ""
echo "▶ 2. PENGGUNAAN MEMORI (RAM)"
# Ambil data RAM dan hitung persentase
ram_total=$(free -m | awk 'NR==2{print $2}')
ram_used=$(free -m | awk 'NR==2{print $3}')
ram_free=$(free -m | awk 'NR==2{print $4}')
ram_persen=$(echo "scale=2; $ram_used * 100 / $ram_total" | bc)

echo "Total RAM: ${ram_total}MB | Terpakai: ${ram_used}MB | Bebas: ${ram_free}MB"
printf "Status Visual RAM: "
peta_grafik "$ram_persen"
echo ""

echo ""
echo "▶ 3. PENGGUNAAN DISK (PENYIMPANAN ROOT /)"
disk_total=$(df -h / | awk 'NR==2{print $2}')
disk_used=$(df -h / | awk 'NR==2{print $3}')
disk_avail=$(df -h / | awk 'NR==2{print $4}')
disk_persen=$(df -p / | awk 'NR==2{print $5}' | tr -d '%')

echo "Kapasitas: ${disk_total} | Terpakai: ${disk_used} | Tersedia: ${disk_avail}"
printf "Status Visual Disk: "
peta_grafik "$disk_persen"
echo ""

echo ""
echo "================================================================="
echo "▶ 4. 5 PROSES TERATAS BERDASARKAN PENGGUNAAN CPU"
echo "================================================================="
echo -e "PID\t\t%CPU\t\tCOMMAND"
ps -eo pid,%cpu,cmd --sort=-%cpu | head -n 6 | tail -n 5 | awk '{printf "%-10s\t%-10s\t%-20s\n", $1, $2, $3}'

echo ""
echo "================================================================="
echo "▶ 5. 5 PROSES TERATAS BERDASARKAN PENGGUNAAN MEMORI"
echo "================================================================="
echo -e "PID\t\t%MEM\t\tCOMMAND"
ps -eo pid,%mem,cmd --sort=-%mem | head -n 6 | tail -n 5 | awk '{printf "%-10s\t%-10s\t%-20s\n", $1, $2, $3}'

echo ""
echo "================================================================="
echo "Pengguna Aktif  : $(who | wc -l) user login | Upaya Gagal: $(grep "Failed password" /var/log/auth.log 2>/dev/null | wc -l) kali"
echo "================================================================="