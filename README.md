https://roadmap.sh/projects/nginx-log-analyser
# Log Analyzer Tool

Sebuah skrip Bash sederhana untuk menganalisis file log server (Nginx/Apache). Proyek ini dibuat sebagai penyelesaian tantangan [Log Analyzer](https://roadmap.sh/projects/log-analyzer) dari roadmap.sh.

## Fitur Utama
Skrip ini secara otomatis mengekstrak dan menampilkan:
- **Top 5 IP addresses** dengan permintaan terbanyak.
- **Top 5 most requested paths** (halaman paling populer).
- **Top 5 response status codes** (kesehatan server).
- **Top 5 user agents** (browser & OS pengunjung).

## Cara Penggunaan

1. **Pastikan file log tersedia:**
   Letakkan file log Anda dengan nama `praktek.log` di direktori yang sama.

2. **Berikan izin eksekusi:**
   ```bash
   chmod +x log-analyzer.sh
