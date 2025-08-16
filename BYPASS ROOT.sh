#!/system/bin/sh
# BYPASS VUNYXITERZ VIP - FINAL VVIP 2025
# SUPPORT FF BIASA & MAX | WAJIB ROOT
# FIREWALL COMBO ANTI-CHEAT + IP AWS + DNS KILL

# 🎨 WARNA
RED='\033[0;31m'; GREEN='\033[1;32m'; YELLOW='\033[1;33m'
BLUE='\033[1;34m'; CYAN='\033[0;36m'; NC='\033[0m'

# 🛑 CEK ROOT
if [ "$(id -u)" != "0" ]; then
  echo -e "${RED}"
  echo "╔════════════════════════════════════════════╗"
  echo "║      ⚠️  AKSES DITOLAK: DEVICE TIDAK ROOT     ║"
  echo "╠════════════════════════════════════════════╣"
  echo "║  SCRIPT INI WAJIB DIJALANKAN DENGAN ROOT    ║"
  echo "║  GUNAKAN TERMINAL ROOT ATAU MT MANAGER ROOT ║"
  echo "╚════════════════════════════════════════════╝"
  echo -e "${NC}"
  exit 1
fi

# 🔧 SET PERMISSION 777 OTOMATIS JIKA DITARUH DI /data/local/tmp/
chmod 777 "$0"

# 🔁 MENU UTAMA
while true; do
  clear
  echo -e "${CYAN}"
  echo "╔════════════════════════════════════════════╗"
  echo "║     🛡️ BYPASS VUNYXITERZ VIP - FINAL VVIP     ║"
  echo "║     SUPPORT FREE FIRE BIASA & MAX [2025]   ║"
  echo "╚════════════════════════════════════════════╝"
  echo -e "${NC}"
  echo -e "${YELLOW}[1]${NC} MULAI BYPASS"
  echo -e "${YELLOW}[2]${NC} BERHENTIKAN & HAPUS FIREWALL"
  echo -e "${YELLOW}[3]${NC} KELUAR"
  echo -ne "\n${BLUE}Pilih opsi (1-3): ${NC}"
  read pilihan

  case "$pilihan" in
    1)
      echo -e "\n${CYAN}[+] MENGAKTIFKAN FIREWALL BYPASS...${NC}"

      # 🚫 BLOKIR PORT HTTP DAN DNS
      iptables -A OUTPUT -p tcp --dport 80 -j DROP
      iptables -A OUTPUT -p udp --dport 53 -j DROP
      iptables -A OUTPUT -p tcp --dport 53 -j DROP

      # 🔐 BLOKIR IP AWS DAN INFRA GARENA
      iptables -A OUTPUT -d 13.0.0.0/8 -j DROP
      iptables -A OUTPUT -d 34.0.0.0/8 -j DROP
      iptables -A OUTPUT -d 35.0.0.0/8 -j DROP
      iptables -A OUTPUT -d 52.0.0.0/8 -j DROP
      iptables -A OUTPUT -d 54.0.0.0/8 -j DROP

      echo -e "${GREEN}[✓] BYPASS VVIP BERHASIL DIAKTIFKAN.${NC}"
      read -p "Tekan ENTER untuk kembali ke menu..."
      ;;
    2)
      echo -e "\n${YELLOW}[!] MENGHAPUS SEMUA FIREWALL...${NC}"

      # 🔁 HAPUS BLOKIR SATU PER SATU (AMAN)
      iptables -D OUTPUT -p tcp --dport 80 -j DROP 2>/dev/null
      iptables -D OUTPUT -p udp --dport 53 -j DROP 2>/dev/null
      iptables -D OUTPUT -p tcp --dport 53 -j DROP 2>/dev/null

      iptables -D OUTPUT -d 13.0.0.0/8 -j DROP 2>/dev/null
      iptables -D OUTPUT -d 34.0.0.0/8 -j DROP 2>/dev/null
      iptables -D OUTPUT -d 35.0.0.0/8 -j DROP 2>/dev/null
      iptables -D OUTPUT -d 52.0.0.0/8 -j DROP 2>/dev/null
      iptables -D OUTPUT -d 54.0.0.0/8 -j DROP 2>/dev/null

      # 🔄 RESET OUTPUT
      iptables -F OUTPUT

      echo -e "${GREEN}[✓] SEMUA BLOKIR TELAH DINONAKTIFKAN.${NC}"
      read -p "Tekan ENTER untuk kembali ke menu..."
      ;;
    3)
      echo -e "${BLUE}👋 TERIMA KASIH - VUNYXITERZVIP OUT${NC}"
      break
      ;;
    *)
      echo -e "${RED}[!] PILIHAN TIDAK VALID. ULANGI.${NC}"
      read -p "Tekan ENTER untuk kembali..."
      ;;
  esac
done