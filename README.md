# 📊 Server Performance Analytics Script with ASCII Visualization

A portable, lightweight, and agentless Shell Script designed to monitor vital Linux server metrics in real-time. This script converts raw system data into clean ASCII bar charts without relying on any heavy third-party software or external dependencies.

## 🚀 Key Features
- **OS & Uptime Analytics:** Displays current OS version, system uptime, and average load.
- **CPU Monitoring:** Calculates live total CPU utilization percentage with visual ASCII charts.
- **Memory & Disk Tracking:** Tracks Used vs. Available RAM and Root Storage (`/`) with exact percentage bars.
- **Process Inspection:** Lists Top 5 processes consuming the highest CPU and Memory.
- **Security Audit:** Counts active logged-in users and detects failed login attempts (`/var/log/auth.log`).

## 🛠️ Prerequisites & Installation

Since this script uses native Linux utilities (`awk`, `df`, `top`, `ps`, `free`), no external installation is required.

1. Clone this repository:
   ```bash
   git clone [https://github.com/USERNAME_KAMU/server-monitoring-project.git](https://github.com/USERNAME_KAMU/server-monitoring-project.git)
   cd server-monitoring-project

2. Give executable permission to the script:
   ```bash chmod +x server-stats.sh

3. Run the monitoring tool: 
   ```bash ./server-stats.sh 

## 📊 Sample Output Preview
=================================================================
          📊 LAPORAN KINERJA SERVER (VISUAL MONITORING)          
=================================================================
Tanggal & Waktu : Sun May 31 09:20:00 WITA 2026
Versi OS        : Ubuntu 24.04 LTS
Waktu Aktif (Up): up 2 hours, 15 minutes
Load Average    : 0.15, 0.08, 0.02
=================================================================

▶ 1. PENGGUNAAN CPU TOTAL
Status Visual CPU: [■■■■□□□□□□] 40%

▶ 2. PENGGUNAAN MEMORI (RAM)
Total RAM: 8192MB | Terpakai: 3276MB | Bebas: 4916MB
Status Visual RAM: [■■■■□□□□□□] 40%

▶ 3. PENGGUNAAN DISK (PENYIMPANAN ROOT /)
Kapasitas: 50G | Terpakai: 20G | Tersedia: 30G
Status Visual Disk: [■■■■□□□□□□] 40%
...