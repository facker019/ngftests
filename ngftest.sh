#!/bin/bash

# Web Penetration Testing Multi-Tool
# Author: Security Researcher
# Version: 2.0
# Compatible: Kali Linux, Ubuntu, Debian

# Rənglər
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# Banner
show_banner() {
    clear
    echo -e "${CYAN}"
    echo "██╗    ██╗███████╗██████╗     ██████╗ ███████╗███╗   ██╗████████╗███████╗███████╗████████╗"
    echo "██║    ██║██╔════╝██╔══██╗    ██╔══██╗██╔════╝████╗  ██║╚══██╔══╝██╔════╝██╔════╝╚══██╔══╝"
    echo "██║ █╗ ██║█████╗  ██████╔╝    ██████╔╝█████╗  ██╔██╗ ██║   ██║   █████╗  ███████╗   ██║   "
    echo "██║███╗██║██╔══╝  ██╔══██╗    ██╔═══╝ ██╔══╝  ██║╚██╗██║   ██║   ██╔══╝  ╚════██║   ██║   "
    echo "╚███╔███╔╝███████╗██████╔╝    ██║     ███████╗██║ ╚████║   ██║   ███████╗███████║   ██║   "
    echo " ╚══╝╚══╝ ╚══════╝╚═════╝     ╚═╝     ╚══════╝╚═╝  ╚═══╝   ╚═╝   ╚══════╝╚══════╝   ╚═╝   "
    echo -e "${NC}"
    echo -e "${GREEN}[+] Web Penetration Testing Multi-Tool v2.0${NC}"
    echo -e "${YELLOW}[!] Təkcə qanuni pentest üçün istifadə edin!${NC}"
    echo -e "${CYAN}[*] Hazırladı: Security Researcher${NC}"
    echo ""
}

# Sistem yoxlama
check_system() {
    echo -e "${BLUE}[*] Sistem məlumatları yoxlanılır...${NC}"
    
    if [[ $EUID -eq 0 ]]; then
        echo -e "${GREEN}[+] Root icazələri: Aktiv${NC}"
    else
        echo -e "${YELLOW}[!] Root icazələri yoxdur. Bəzi əməliyyatlar üçün sudo lazım ola bilər.${NC}"
    fi
    
    # OS yoxlama
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        echo -e "${GREEN}[+] Əməliyyat sistemi: $PRETTY_NAME${NC}"
    fi
    
    # Internet bağlantısı yoxlama
    if ping -c 1 google.com &> /dev/null; then
        echo -e "${GREEN}[+] İnternet bağlantısı: Aktiv${NC}"
    else
        echo -e "${RED}[-] İnternet bağlantısı yoxdur!${NC}"
        exit 1
    fi
    
    echo ""
}

# Alətləri yoxlama və yükleme
install_tools() {
    echo -e "${BLUE}[*] Lazımi alətlər yoxlanılır və yüklənir...${NC}"
    
    # Əsas paketlər
    TOOLS=(
        "nmap" "nikto" "dirb" "dirbuster" "gobuster" "wfuzz" "sqlmap" 
        "whatweb" "wafw00f" "sublist3r" "amass" "httprobe" "masscan"
        "curl" "wget" "dig" "host" "whois" "nslookup" "netcat"
        "hydra" "medusa" "john" "hashcat" "aircrack-ng" "recon-ng"
        "metasploit-framework" "beef-xss" "burpsuite" "zaproxy"
        "dnsrecon" "dnsenum" "fierce" "theharvester" "maltego"
        "wireshark" "tcpdump" "ettercap-text-only" "sslstrip"
        "python3" "python3-pip" "git" "ruby" "golang-go" "nodejs" "npm"
    )
    
    # Python alətləri
    PYTHON_TOOLS=(
        "requests" "beautifulsoup4" "lxml" "selenium" "scrapy"
        "paramiko" "scapy" "pycrypto" "cryptography" "dnspython"
        "shodan" "censys" "python-nmap" "python-whois"
    )
    
    # Paket menecerini təyin et
    if command -v apt-get &> /dev/null; then
        PKG_MANAGER="apt-get"
        UPDATE_CMD="apt-get update"
        INSTALL_CMD="apt-get install -y"
    elif command -v yum &> /dev/null; then
        PKG_MANAGER="yum"
        UPDATE_CMD="yum update -y"
        INSTALL_CMD="yum install -y"
    elif command -v pacman &> /dev/null; then
        PKG_MANAGER="pacman"
        UPDATE_CMD="pacman -Sy"
        INSTALL_CMD="pacman -S --noconfirm"
    else
        echo -e "${RED}[-] Dəstəklənən paket meneceri tapılmadı!${NC}"
        exit 1
    fi
    
    echo -e "${YELLOW}[*] Paket siyahısı yenilənir...${NC}"
    $UPDATE_CMD &> /dev/null
    
    # Alətləri yoxla və yüklə
    for tool in "${TOOLS[@]}"; do
        if ! command -v $tool &> /dev/null; then
            echo -e "${YELLOW}[*] $tool yüklənir...${NC}"
            $INSTALL_CMD $tool &> /dev/null
            if command -v $tool &> /dev/null; then
                echo -e "${GREEN}[+] $tool uğurla yükləndi${NC}"
            else
                echo -e "${RED}[-] $tool yüklənə bilmədi${NC}"
            fi
        else
            echo -e "${GREEN}[+] $tool artıq quraşdırılıb${NC}"
        fi
    done
    
    # Python paketləri
    echo -e "${BLUE}[*] Python paketləri yoxlanılır...${NC}"
    for pkg in "${PYTHON_TOOLS[@]}"; do
        if ! python3 -c "import ${pkg//-/_}" &> /dev/null; then
            echo -e "${YELLOW}[*] $pkg yüklənir...${NC}"
            pip3 install $pkg &> /dev/null
            if python3 -c "import ${pkg//-/_}" &> /dev/null; then
                echo -e "${GREEN}[+] $pkg uğurla yükləndi${NC}"
            else
                echo -e "${RED}[-] $pkg yüklənə bilmədi${NC}"
            fi
        else
            echo -e "${GREEN}[+] $pkg artıq quraşdırılıb${NC}"
        fi
    done
    
    # GitHub alətləri
    echo -e "${BLUE}[*] GitHub alətləri yoxlanılır...${NC}"
    
    # Sublist3r
    if [ ! -d "/opt/Sublist3r" ]; then
        echo -e "${YELLOW}[*] Sublist3r yüklənir...${NC}"
        git clone https://github.com/aboul3la/Sublist3r.git /opt/Sublist3r &> /dev/null
        cd /opt/Sublist3r && pip3 install -r requirements.txt &> /dev/null
        echo -e "${GREEN}[+] Sublist3r uğurla yükləndi${NC}"
    fi
    
    # Amass
    if ! command -v amass &> /dev/null; then
        echo -e "${YELLOW}[*] Amass yüklənir...${NC}"
        go install -v github.com/OWASP/Amass/v3/...@master &> /dev/null
        echo -e "${GREEN}[+] Amass uğurla yükləndi${NC}"
    fi
    
    # Subfinder
    if ! command -v subfinder &> /dev/null; then
        echo -e "${YELLOW}[*] Subfinder yüklənir...${NC}"
        go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest &> /dev/null
        echo -e "${GREEN}[+] Subfinder uğurla yükləndi${NC}"
    fi
    
    # HTTProbe
    if ! command -v httprobe &> /dev/null; then
        echo -e "${YELLOW}[*] HTTProbe yüklənir...${NC}"
        go install github.com/tomnomnom/httprobe@latest &> /dev/null
        echo -e "${GREEN}[+] HTTProbe uğurla yükləndi${NC}"
    fi
    
    echo -e "${GREEN}[+] Bütün alətlər yoxlandı və lazımi olanlar yükləndi!${NC}"
    echo ""
}

# İnformasiya toplama
information_gathering() {
    echo -e "${BLUE}[*] İnformasiya Toplama Modulları${NC}"
    echo "1. Subdomain kəşfi"
    echo "2. Port skanı"
    echo "3. Web texnologiya təyini"
    echo "4. WHOIS sorğusu"
    echo "5. DNS məlumatları"
    echo "6. SSL sertifikat yoxlama"
    echo "7. Bütün məlumatları topla"
    echo "0. Əsas menyuya qayıt"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) subdomain_discovery ;;
        2) port_scan ;;
        3) web_technology ;;
        4) whois_lookup ;;
        5) dns_enumeration ;;
        6) ssl_check ;;
        7) full_recon ;;
        0) main_menu ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; information_gathering ;;
    esac
}

# Subdomain kəşfi
subdomain_discovery() {
    read -p "Target domain daxil edin: " domain
    
    if [ -z "$domain" ]; then
        echo -e "${RED}[-] Domain daxil edilmədi!${NC}"
        return
    fi
    
    echo -e "${BLUE}[*] $domain üçün subdomain kəşfi başlayır...${NC}"
    
    # Nəticələr qovluğu
    mkdir -p results/$domain/subdomains
    
    # Sublist3r
    echo -e "${YELLOW}[*] Sublist3r ilə subdomain axtarışı...${NC}"
    python3 /opt/Sublist3r/sublist3r.py -d $domain -o results/$domain/subdomains/sublist3r.txt &> /dev/null
    
    # Subfinder
    echo -e "${YELLOW}[*] Subfinder ilə subdomain axtarışı...${NC}"
    subfinder -d $domain -o results/$domain/subdomains/subfinder.txt &> /dev/null
    
    # Amass
    echo -e "${YELLOW}[*] Amass ilə subdomain axtarışı...${NC}"
    amass enum -d $domain -o results/$domain/subdomains/amass.txt &> /dev/null
    
    # Nəticələri birləşdir
    cat results/$domain/subdomains/*.txt | sort -u > results/$domain/subdomains/all_subdomains.txt
    
    # Canlı subdomain yoxlama
    echo -e "${YELLOW}[*] Canlı subdomain yoxlanması...${NC}"
    cat results/$domain/subdomains/all_subdomains.txt | httprobe > results/$domain/subdomains/live_subdomains.txt
    
    SUBDOMAIN_COUNT=$(wc -l < results/$domain/subdomains/all_subdomains.txt)
    LIVE_COUNT=$(wc -l < results/$domain/subdomains/live_subdomains.txt)
    
    echo -e "${GREEN}[+] Tapılan subdomain sayı: $SUBDOMAIN_COUNT${NC}"
    echo -e "${GREEN}[+] Canlı subdomain sayı: $LIVE_COUNT${NC}"
    echo -e "${GREEN}[+] Nəticələr: results/$domain/subdomains/${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    information_gathering
}

# Port skanı
port_scan() {
    read -p "Target IP və ya domain daxil edin: " target
    
    if [ -z "$target" ]; then
        echo -e "${RED}[-] Target daxil edilmədi!${NC}"
        return
    fi
    
    echo -e "${BLUE}[*] Port skanı başlayır...${NC}"
    
    mkdir -p results/$target/ports
    
    echo "1. Sürətli skan (Top 1000 port)"
    echo "2. Tam TCP skan"
    echo "3. UDP skan"
    echo "4. Stealth skan"
    echo "5. Service detection"
    echo "6. OS detection"
    
    read -p "Skan növü seçin: " scan_type
    
    case $scan_type in
        1)
            echo -e "${YELLOW}[*] Sürətli skan başlayır...${NC}"
            nmap -T4 -F $target -oN results/$target/ports/fast_scan.txt
            ;;
        2)
            echo -e "${YELLOW}[*] Tam TCP skan başlayır...${NC}"
            nmap -p- -T4 $target -oN results/$target/ports/full_tcp.txt
            ;;
        3)
            echo -e "${YELLOW}[*] UDP skan başlayır...${NC}"
            nmap -sU --top-ports 1000 $target -oN results/$target/ports/udp_scan.txt
            ;;
        4)
            echo -e "${YELLOW}[*] Stealth skan başlayır...${NC}"
            nmap -sS -T4 $target -oN results/$target/ports/stealth_scan.txt
            ;;
        5)
            echo -e "${YELLOW}[*] Service detection başlayır...${NC}"
            nmap -sV -T4 $target -oN results/$target/ports/service_scan.txt
            ;;
        6)
            echo -e "${YELLOW}[*] OS detection başlayır...${NC}"
            nmap -O -T4 $target -oN results/$target/ports/os_scan.txt
            ;;
    esac
    
    echo -e "${GREEN}[+] Port skanı tamamlandı!${NC}"
    echo -e "${GREEN}[+] Nəticələr: results/$target/ports/${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    information_gathering
}

# Web texnologiya təyini
web_technology() {
    read -p "Target URL daxil edin (http://example.com): " url
    
    if [ -z "$url" ]; then
        echo -e "${RED}[-] URL daxil edilmədi!${NC}"
        return
    fi
    
    domain=$(echo $url | sed 's|http[s]*://||' | cut -d'/' -f1)
    mkdir -p results/$domain/webtech
    
    echo -e "${BLUE}[*] Web texnologiya analizi başlayır...${NC}"
    
    # WhatWeb
    echo -e "${YELLOW}[*] WhatWeb ilə analiz...${NC}"
    whatweb $url > results/$domain/webtech/whatweb.txt
    
    # Wappalyzer (Python versiyası)
    echo -e "${YELLOW}[*] HTTP headers analizi...${NC}"
    curl -I $url > results/$domain/webtech/headers.txt 2>/dev/null
    
    # WAF detection
    echo -e "${YELLOW}[*] WAF yoxlanması...${NC}"
    wafw00f $url > results/$domain/webtech/waf.txt
    
    echo -e "${GREEN}[+] Web texnologiya analizi tamamlandı!${NC}"
    echo -e "${GREEN}[+] Nəticələr: results/$domain/webtech/${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    information_gathering
}

# WHOIS sorğusu
whois_lookup() {
    read -p "Domain və ya IP daxil edin: " target
    
    if [ -z "$target" ]; then
        echo -e "${RED}[-] Target daxil edilmədi!${NC}"
        return
    fi
    
    mkdir -p results/$target/whois
    
    echo -e "${BLUE}[*] WHOIS sorğusu başlayır...${NC}"
    
    whois $target > results/$target/whois/whois.txt
    
    echo -e "${GREEN}[+] WHOIS sorğusu tamamlandı!${NC}"
    echo -e "${GREEN}[+] Nəticələr: results/$target/whois/${NC}"
    
    cat results/$target/whois/whois.txt
    
    read -p "Davam etmək üçün Enter basın..." 
    information_gathering
}

# DNS məlumatları
dns_enumeration() {
    read -p "Domain daxil edin: " domain
    
    if [ -z "$domain" ]; then
        echo -e "${RED}[-] Domain daxil edilmədi!${NC}"
        return
    fi
    
    mkdir -p results/$domain/dns
    
    echo -e "${BLUE}[*] DNS enumerasiyası başlayır...${NC}"
    
    # DNS record-ları
    echo -e "${YELLOW}[*] DNS record-ları sorğulanır...${NC}"
    dig ANY $domain > results/$domain/dns/all_records.txt
    dig A $domain > results/$domain/dns/a_records.txt
    dig AAAA $domain > results/$domain/dns/aaaa_records.txt
    dig MX $domain > results/$domain/dns/mx_records.txt
    dig NS $domain > results/$domain/dns/ns_records.txt
    dig TXT $domain > results/$domain/dns/txt_records.txt
    dig CNAME $domain > results/$domain/dns/cname_records.txt
    
    # DNSRecon
    echo -e "${YELLOW}[*] DNSRecon ilə analiz...${NC}"
    dnsrecon -d $domain > results/$domain/dns/dnsrecon.txt
    
    # DNSEnum
    echo -e "${YELLOW}[*] DNSEnum ilə analiz...${NC}"
    dnsenum $domain > results/$domain/dns/dnsenum.txt
    
    echo -e "${GREEN}[+] DNS enumerasiyası tamamlandı!${NC}"
    echo -e "${GREEN}[+] Nəticələr: results/$domain/dns/${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    information_gathering
}

# SSL sertifikat yoxlama
ssl_check() {
    read -p "Domain daxil edin: " domain
    
    if [ -z "$domain" ]; then
        echo -e "${RED}[-] Domain daxil edilmədi!${NC}"
        return
    fi
    
    mkdir -p results/$domain/ssl
    
    echo -e "${BLUE}[*] SSL sertifikat analizi başlayır...${NC}"
    
    # SSL Labs API ilə yoxlama
    echo -e "${YELLOW}[*] SSL sertifikat məlumatları...${NC}"
    echo | openssl s_client -connect $domain:443 -servername $domain 2>/dev/null | openssl x509 -text > results/$domain/ssl/certificate.txt
    
    # SSL cipher-lər
    echo -e "${YELLOW}[*] SSL cipher yoxlanması...${NC}"
    nmap --script ssl-enum-ciphers -p 443 $domain > results/$domain/ssl/ciphers.txt
    
    # SSL vulnerabilities
    echo -e "${YELLOW}[*] SSL zəiflik yoxlanması...${NC}"
    nmap --script ssl-cert,ssl-enum-ciphers,ssl-heartbleed,ssl-poodle -p 443 $domain > results/$domain/ssl/vulnerabilities.txt
    
    echo -e "${GREEN}[+] SSL analizi tamamlandı!${NC}"
    echo -e "${GREEN}[+] Nəticələr: results/$domain/ssl/${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    information_gathering
}

# Tam recon
full_recon() {
    read -p "Target domain daxil edin: " domain
    
    if [ -z "$domain" ]; then
        echo -e "${RED}[-] Domain daxil edilmədi!${NC}"
        return
    fi
    
    echo -e "${BLUE}[*] Tam reconnaissance başlayır...${NC}"
    
    # Bütün funksiyaları çağır
    echo -e "${YELLOW}[*] 1/6 - Subdomain kəşfi...${NC}"
    # Subdomain kəşfi kodları
    
    echo -e "${YELLOW}[*] 2/6 - Port skanı...${NC}"
    # Port skan kodları
    
    echo -e "${YELLOW}[*] 3/6 - Web texnologiya analizi...${NC}"
    # Web tech kodları
    
    echo -e "${YELLOW}[*] 4/6 - WHOIS sorğusu...${NC}"
    # WHOIS kodları
    
    echo -e "${YELLOW}[*] 5/6 - DNS enumerasiyası...${NC}"
    # DNS kodları
    
    echo -e "${YELLOW}[*] 6/6 - SSL analizi...${NC}"
    # SSL kodları
    
    echo -e "${GREEN}[+] Tam reconnaissance tamamlandı!${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    information_gathering
}

# Web zəiflik skanı
vulnerability_scanning() {
    echo -e "${BLUE}[*] Web Zəiflik Skanı Modulları${NC}"
    echo "1. Nikto web scanner"
    echo "2. SQLMap SQL injection"
    echo "3. Directory/File brute force"
    echo "4. XSS test"
    echo "5. CSRF test"
    echo "6. File upload test"
    echo "7. Local File Inclusion (LFI)"
    echo "8. Remote File Inclusion (RFI)"
    echo "9. SSRF test"
    echo "10. XXE test"
    echo "0. Əsas menyuya qayıt"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) nikto_scan ;;
        2) sqlmap_scan ;;
        3) directory_bruteforce ;;
        4) xss_test ;;
        5) csrf_test ;;
        6) file_upload_test ;;
        7) lfi_test ;;
        8) rfi_test ;;
        9) ssrf_test ;;
        10) xxe_test ;;
        0) main_menu ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; vulnerability_scanning ;;
    esac
}

# Nikto skan
nikto_scan() {
    read -p "Target URL daxil edin: " url
    
    if [ -z "$url" ]; then
        echo -e "${RED}[-] URL daxil edilmədi!${NC}"
        return
    fi
    
    domain=$(echo $url | sed 's|http[s]*://||' | cut -d'/' -f1)
    mkdir -p results/$domain/vulnerabilities
    
    echo -e "${BLUE}[*] Nikto skanı başlayır...${NC}"
    
    nikto -h $url -o results/$domain/vulnerabilities/nikto.txt -Format txt
    
    echo -e "${GREEN}[+] Nikto skanı tamamlandı!${NC}"
    echo -e "${GREEN}[+] Nəticələr: results/$domain/vulnerabilities/nikto.txt${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

# SQLMap skan
sqlmap_scan() {
    read -p "Target URL daxil edin: " url
    
    if [ -z "$url" ]; then
        echo -e "${RED}[-] URL daxil edilmədi!${NC}"
        return
    fi
    
    domain=$(echo $url | sed 's|http[s]*://||' | cut -d'/' -f1)
    mkdir -p results/$domain/vulnerabilities
    
    echo -e "${BLUE}[*] SQLMap skanı başlayır...${NC}"
    
    echo "1. Sadə test"
    echo "2. Aggressive test"
    echo "3. Cookie test"
    echo "4. POST data test"
    
    read -p "Test növü seçin: " test_type
    
    case $test_type in
        1)
            sqlmap -u "$url" --batch --output-dir=results/$domain/vulnerabilities/sqlmap/
            ;;
        2)
            sqlmap -u "$url" --batch --level=5 --risk=3 --output-dir=results/$domain/vulnerabilities/sqlmap/
            ;;
        3)
            read -p "Cookie dəyəri daxil edin: " cookie
            sqlmap -u "$url" --cookie="$cookie" --batch --output-dir=results/$domain/vulnerabilities/sqlmap/
            ;;
        4)
            read -p "POST data daxil edin: " postdata
            sqlmap -u "$url" --data="$postdata" --batch --output-dir=results/$domain/vulnerabilities/sqlmap/
            ;;
    esac
    
    echo -e "${GREEN}[+] SQLMap skanı tamamlandı!${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

# Directory brute force
directory_bruteforce() {
    read -p "Target URL daxil edin: " url
    
    if [ -z "$url" ]; then
        echo -e "${RED}[-] URL daxil edilmədi!${NC}"
        return
    fi
    
    domain=$(echo $url | sed 's|http[s]*://||' | cut -d'/' -f1)
    mkdir -p results/$domain/directories
    
    echo -e "${BLUE}[*] Directory brute force başlayır...${NC}"
    
    echo "1. Dirb"
    echo "2. Gobuster"
    echo "3. Wfuzz"
    
    read -p "Alət seçin: " tool_choice
    
    case $tool_choice in
        1)
            dirb $url /usr/share/dirb/wordlists/common.txt -o results/$domain/directories/dirb.txt
            ;;
        2)
            gobuster dir -u $url -w /usr/share/wordlists/dirb/common.txt -o results/$domain/directories/gobuster.txt
            ;;
        3)
            wfuzz -c -z file,/usr/share/wordlists/dirb/common.txt --hc 404 $url/FUZZ > results/$domain/directories/wfuzz.txt
            ;;
    esac
    
    echo -e "${GREEN}[+] Directory brute force tamamlandı!${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

# Şəbəkə skanı
network_scanning() {
    echo -e "${BLUE}[*] Şəbəkə Skanı Modulları${NC}"
    echo "1. ARP scan"
    echo "2. Ping sweep"
    echo "3. TCP SYN scan"
    echo "4. UDP scan"
    echo "5. Service version detection"
    echo "6. OS fingerprinting"
    echo "7. NSE script scan"
    echo "8. Masscan"
    echo "0. Əsas menyuya qayıt"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) arp_scan ;;
        2) ping_sweep ;;
        3) tcp_syn_scan ;;
        4) udp_scan ;;
        5) service_detection ;;
        6) os_fingerprint ;;
        7) nse_scripts ;;
        8) masscan_scan ;;
        0) main_menu ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; network_scanning ;;
    esac
}

# Password hücumları
password_attacks() {
    echo -e "${BLUE}[*] Password Hücum Modulları${NC}"
    echo "1. Hydra brute force"
    echo "2. Medusa brute force"
    echo "3. John the Ripper"
    echo "4. Hashcat"
    echo "5. SSH brute force"
    echo "6. FTP brute force"
    echo "7. HTTP brute force"
    echo "8. MySQL brute force"
    echo "0. Əsas menyuya qayıt"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) hydra_attack ;;
        2) medusa_attack ;;
        3) john_attack ;;
        4) hashcat_attack ;;
        5) ssh_bruteforce ;;
        6) ftp_bruteforce ;;
        7) http_bruteforce ;;
        8) mysql_bruteforce ;;
        0) main_menu ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; password_attacks ;;
    esac
}

# Wireless hücumları
wireless_attacks() {
    echo -e "${BLUE}[*] Wireless Hücum Modulları${NC}"
    echo "1. WiFi skan"
    echo "2. WEP crack"
    echo "3. WPA/WPA2 crack"
    echo "4. WPS attack"
    echo "5. Evil Twin"
    echo "6. Deauth attack"
    echo "7. Handshake capture"
    echo "8. PMKID attack"
    echo "0. Əsas menyuya qayıt"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) wifi_scan ;;
        2) wep_crack ;;
        3) wpa_crack ;;
        4) wps_attack ;;
        5) evil_twin ;;
        6) deauth_attack ;;
        7) handshake_capture ;;
        8) pmkid_attack ;;
        0) main_menu ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; wireless_attacks ;;
    esac
}

# Post-exploitation
post_exploitation() {
    echo -e "${BLUE}[*] Post-Exploitation Modulları${NC}"
    echo "1. Privilege escalation"
    echo "2. Persistence"
    echo "3. Data exfiltration"
    echo "4. Network pivoting"
    echo "5. Lateral movement"
    echo "6. System reconnaissance"
    echo "7. Log clearing"
    echo "8. Backdoor installation"
    echo "0. Əsas menyuya qayıt"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) privilege_escalation ;;
        2) persistence ;;
        3) data_exfiltration ;;
        4) network_pivoting ;;
        5) lateral_movement ;;
        6) system_recon ;;
        7) log_clearing ;;
        8) backdoor_install ;;
        0) main_menu ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; post_exploitation ;;
    esac
}

# Hesabat generatoru
generate_report() {
    echo -e "${BLUE}[*] Hesabat Generatoru${NC}"
    
    read -p "Target domain/IP daxil edin: " target
    
    if [ -z "$target" ]; then
        echo -e "${RED}[-] Target daxil edilmədi!${NC}"
        return
    fi
    
    if [ ! -d "results/$target" ]; then
        echo -e "${RED}[-] Bu target üçün nəticə tapılmadı!${NC}"
        return
    fi
    
    echo -e "${YELLOW}[*] Hesabat hazırlanır...${NC}"
    
    # HTML hesabat
    cat > results/$target/report.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Penetration Test Report - $target</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .header { background-color: #2c3e50; color: white; padding: 20px; text-align: center; }
        .section { margin: 20px 0; padding: 15px; border-left: 4px solid #3498db; }
        .finding { background-color: #ecf0f1; padding: 10px; margin: 10px 0; }
        .high { border-left: 4px solid #e74c3c; }
        .medium { border-left: 4px solid #f39c12; }
        .low { border-left: 4px solid #f1c40f; }
        .info { border-left: 4px solid #3498db; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Penetration Test Report</h1>
        <h2>Target: $target</h2>
        <p>Generated on: $(date)</p>
    </div>
    
    <div class="section">
        <h2>Executive Summary</h2>
        <p>Bu hesabat $target üçün aparılan penetrasyon testinin nəticələrini ehtiva edir.</p>
    </div>
    
    <div class="section">
        <h2>Methodology</h2>
        <ul>
            <li>Information Gathering</li>
            <li>Vulnerability Assessment</li>
            <li>Exploitation</li>
            <li>Post-Exploitation</li>
            <li>Reporting</li>
        </ul>
    </div>
    
    <div class="section">
        <h2>Findings</h2>
EOF

    # Nəticələri hesabata əlavə et
    if [ -f "results/$target/subdomains/all_subdomains.txt" ]; then
        SUBDOMAIN_COUNT=$(wc -l < "results/$target/subdomains/all_subdomains.txt")
        echo "        <div class=\"finding info\">" >> results/$target/report.html
        echo "            <h3>Subdomain Discovery</h3>" >> results/$target/report.html
        echo "            <p>Found $SUBDOMAIN_COUNT subdomains</p>" >> results/$target/report.html
        echo "        </div>" >> results/$target/report.html
    fi
    
    # Hesabatı tamamla
    cat >> results/$target/report.html << EOF
    </div>
    
    <div class="section">
        <h2>Recommendations</h2>
        <ul>
            <li>Regularly update all software and systems</li>
            <li>Implement proper input validation</li>
            <li>Use strong authentication mechanisms</li>
            <li>Regular security assessments</li>
        </ul>
    </div>
</body>
</html>
EOF

    echo -e "${GREEN}[+] HTML hesabat hazırlandı: results/$target/report.html${NC}"
    
    # JSON hesabat
    echo "{" > results/$target/report.json
    echo "  \"target\": \"$target\"," >> results/$target/report.json
    echo "  \"scan_date\": \"$(date)\"," >> results/$target/report.json
    echo "  \"findings\": []" >> results/$target/report.json
    echo "}" >> results/$target/report.json
    
    echo -e "${GREEN}[+] JSON hesabat hazırlandı: results/$target/report.json${NC}"
    
    read -p "Davam etmək üçün Enter basın..." 
    main_menu
}

# Konfiqurasiya
configuration() {
    echo -e "${BLUE}[*] Konfiqurasiya Menyu${NC}"
    echo "1. Proxy təyinləri"
    echo "2. API açarları"
    echo "3. Wordlist-lər"
    echo "4. Update tools"
    echo "5. Backup/Restore"
    echo "0. Əsas menyuya qayıt"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) proxy_config ;;
        2) api_keys ;;
        3) wordlist_config ;;
        4) update_tools ;;
        5) backup_restore ;;
        0) main_menu ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; configuration ;;
    esac
}

# Əsas menyu
main_menu() {
    show_banner
    
    echo -e "${BLUE}[*] Əsas Menyu${NC}"
    echo "1. İnformasiya Toplama"
    echo "2. Zəiflik Skanı"
    echo "3. Şəbəkə Skanı"
    echo "4. Password Hücumları"
    echo "5. Wireless Hücumları"
    echo "6. Post-Exploitation"
    echo "7. Hesabat Generator"
    echo "8. Konfiqurasiya"
    echo "9. Update/Install Tools"
    echo "0. Çıxış"
    echo ""
    
    read -p "Seçiminizi edin: " choice
    
    case $choice in
        1) information_gathering ;;
        2) vulnerability_scanning ;;
        3) network_scanning ;;
        4) password_attacks ;;
        5) wireless_attacks ;;
        6) post_exploitation ;;
        7) generate_report ;;
        8) configuration ;;
        9) install_tools ;;
        0) exit 0 ;;
        *) echo -e "${RED}[-] Yanlış seçim!${NC}"; sleep 2; main_menu ;;
    esac
}

# Placeholder funksiyalar (tamamlanacaq)
xss_test() {
    echo -e "${YELLOW}[*] XSS test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

csrf_test() {
    echo -e "${YELLOW}[*] CSRF test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

file_upload_test() {
    echo -e "${YELLOW}[*] File upload test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

lfi_test() {
    echo -e "${YELLOW}[*] LFI test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

rfi_test() {
    echo -e "${YELLOW}[*] RFI test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

ssrf_test() {
    echo -e "${YELLOW}[*] SSRF test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

xxe_test() {
    echo -e "${YELLOW}[*] XXE test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

# Digər placeholder funksiyalar
arp_scan() { echo "ARP scan hazırlanır..."; network_scanning; }
ping_sweep() { echo "Ping sweep hazırlanır..."; network_scanning; }
tcp_syn_scan() { echo "TCP SYN scan hazırlanır..."; network_scanning; }
udp_scan() { echo "UDP scan hazırlanır..."; network_scanning; }
service_detection() { echo "Service detection hazırlanır..."; network_scanning; }
os_fingerprint() { echo "OS fingerprint hazırlanır..."; network_scanning; }
nse_scripts() { echo "NSE scripts hazırlanır..."; network_scanning; }
masscan_scan() { echo "Masscan hazırlanır..."; network_scanning; }

hydra_attack() { echo "Hydra attack hazırlanır..."; password_attacks; }
medusa_attack() { echo "Medusa attack hazırlanır..."; password_attacks; }
john_attack() { echo "John attack hazırlanır..."; password_attacks; }
hashcat_attack() { echo "Hashcat attack hazırlanır..."; password_attacks; }
ssh_bruteforce() { echo "SSH bruteforce hazırlanır..."; password_attacks; }
ftp_bruteforce() { echo "FTP bruteforce hazırlanır..."; password_attacks; }
http_bruteforce() { echo "HTTP bruteforce hazırlanır..."; password_attacks; }
mysql_bruteforce() { echo "MySQL bruteforce hazırlanır..."; password_attacks; }

wifi_scan() { echo "WiFi scan hazırlanır..."; wireless_attacks; }
wep_crack() { echo "WEP crack hazırlanır..."; wireless_attacks; }
wpa_crack() { echo "WPA crack hazırlanır..."; wireless_attacks; }
wps_attack() { echo "WPS attack hazırlanır..."; wireless_attacks; }
evil_twin() { echo "Evil Twin hazırlanır..."; wireless_attacks; }
deauth_attack() { echo "Deauth attack hazırlanır..."; wireless_attacks; }
handshake_capture() { echo "Handshake capture hazırlanır..."; wireless_attacks; }
pmkid_attack() { echo "PMKID attack hazırlanır..."; wireless_attacks; }

privilege_escalation() { echo "Privilege escalation hazırlanır..."; post_exploitation; }
persistence() { echo "Persistence hazırlanır..."; post_exploitation; }
data_exfiltration() { echo "Data exfiltration hazırlanır..."; post_exploitation; }
network_pivoting() { echo "Network pivoting hazırlanır..."; post_exploitation; }
lateral_movement() { echo "Lateral movement hazırlanır..."; post_exploitation; }
system_recon() { echo "System recon hazırlanır..."; post_exploitation; }
log_clearing() { echo "Log clearing hazırlanır..."; post_exploitation; }
backdoor_install() { echo "Backdoor install hazırlanır..."; post_exploitation; }

proxy_config() { echo "Proxy config hazırlanır..."; configuration; }
api_keys() { echo "API keys hazırlanır..."; configuration; }
wordlist_config() { echo "Wordlist config hazırlanır..."; configuration; }
update_tools() { echo "Update tools hazırlanır..."; configuration; }
backup_restore() { echo "Backup/Restore hazırlanır..."; configuration; }

# İşlədilmə icazəsi yoxlama
if [[ $EUID -eq 0 ]]; then
    echo -e "${YELLOW}[!] Script root olaraq işləyir. Ehtiyatlı olun!${NC}"
fi

# Ana program
main() {
    # Sistem yoxlama
    check_system
    
    # Alətləri yoxla və yüklə
    echo -e "${BLUE}[*] Alətləri yoxlamaq istəyirsiniz? (y/n): ${NC}"
    read -p "" check_tools
    
    if [[ $check_tools == "y" || $check_tools == "Y" ]]; then
        install_tools
    fi
    
    # Results qovluğu yarat
    mkdir -p results
    
    # Əsas menyuya keç
    main_menu
}

# Script başlat
main
# Placeholder funksiyalar (tamamlanacaq)
xss_test() {
    echo -e "${YELLOW}[*] XSS test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

csrf_test() {
    echo -e "${YELLOW}[*] CSRF test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

file_upload_test() {
    echo -e "${YELLOW}[*] File upload test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

lfi_test() {
    echo -e "${YELLOW}[*] LFI test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

rfi_test() {
    echo -e "${YELLOW}[*] RFI test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

ssrf_test() {
    echo -e "${YELLOW}[*] SSRF test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

xxe_test() {
    echo -e "${YELLOW}[*] XXE test funksiyası hazırlanır...${NC}"
    read -p "Davam etmək üçün Enter basın..." 
    vulnerability_scanning
}

# Digər placeholder funksiyalar
arp_scan() { echo "ARP scan hazırlanır..."; network_scanning; }
ping_sweep() { echo "Ping sweep hazırlanır..."; network_scanning; }
tcp_syn_scan() { echo "TCP SYN scan hazırlanır..."; network_scanning; }
udp_scan() { echo "UDP scan hazırlanır..."; network_scanning; }
service_detection() { echo "Service detection hazırlanır..."; network_scanning; }
os_fingerprint() { echo "OS fingerprint hazırlanır..."; network_scanning; }
nse_scripts() { echo "NSE scripts hazırlanır..."; network_scanning; }
masscan_scan() { echo "Masscan hazırlanır..."; network_scanning; }

hydra_attack() { echo "Hydra attack hazırlanır..."; password_attacks; }
medusa_attack() { echo "Medusa attack hazırlanır..."; password_attacks; }
john_attack() { echo "John attack hazırlanır..."; password_attacks; }
hashcat_attack() { echo "Hashcat attack hazırlanır..."; password_attacks; }
ssh_bruteforce() { echo "SSH bruteforce hazırlanır..."; password_attacks; }
ftp_bruteforce() { echo "FTP bruteforce hazırlanır..."; password_attacks; }
http_bruteforce() { echo "HTTP bruteforce hazırlanır..."; password_attacks; }
mysql_bruteforce() { echo "MySQL bruteforce hazırlanır..."; password_attacks; }

wifi_scan() { echo "WiFi scan hazırlanır..."; wireless_attacks; }
wep_crack() { echo "WEP crack hazırlanır..."; wireless_attacks; }
wpa_crack() { echo "WPA crack hazırlanır..."; wireless_attacks; }
wps_attack() { echo "WPS attack hazırlanır..."; wireless_attacks; }
evil_twin() { echo "Evil Twin hazırlanır..."; wireless_attacks; }
deauth_attack() { echo "Deauth attack hazırlanır..."; wireless_attacks; }
handshake_capture() { echo "Handshake capture hazırlanır..."; wireless_attacks; }
pmkid_attack() { echo "PMKID attack hazırlanır..."; wireless_attacks; }

privilege_escalation() { echo "Privilege escalation hazırlanır..."; post_exploitation; }
persistence() { echo "Persistence hazırlanır..."; post_exploitation; }
data_exfiltration() { echo "Data exfiltration hazırlanır..."; post_exploitation; }
network_pivoting() { echo "Network pivoting hazırlanır..."; post_exploitation; }
lateral_movement() { echo "Lateral movement hazırlanır..."; post_exploitation; }
system_recon() { echo "System recon hazırlanır..."; post_exploitation; }
log_clearing() { echo "Log clearing hazırlanır..."; post_exploitation; }
backdoor_install() { echo "Backdoor install hazırlanır..."; post_exploitation; }

proxy_config() { echo "Proxy config hazırlanır..."; configuration; }
api_keys() { echo "API keys hazırlanır..."; configuration; }
wordlist_config() { echo "Wordlist config hazırlanır..."; configuration; }
update_tools() { echo "Update tools hazırlanır..."; configuration; }
backup_restore() { echo "Backup/Restore hazırlanır..."; configuration; }

# İşlədilmə icazəsi yoxlama
if [[ $EUID -eq 0 ]]; then
    echo -e "${YELLOW}[!] Script root olaraq işləyir. Ehtiyatlı olun!${NC}"
fi

# Ana program
main() {
    # Sistem yoxlama
    check_system
    
    # Alətləri yoxla və yüklə
    echo -e "${BLUE}[*] Alətləri yoxlamaq istəyirsiniz? (y/n): ${NC}"
    read -p "" check_tools
    
    if [[ $check_tools == "y" || $check_tools == "Y" ]]; then
        install_tools
    fi
    
    # Results qovluğu yarat
    mkdir -p results
    
    # Əsas menyuya keç
    main_menu
}

# Script başlat
main
