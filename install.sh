#!/bin/bash
clear
echo -e "\e[1;34m[*] Installing Lawra OS core dependencies...\e[0m"
pkg update && pkg upgrade -y
pkg install figlet toilet lolcat git python -y

cat << 'EOF' > lawra.py
import time, sys, os
def tp(text):
    for char in text:
        sys.stdout.write(char); sys.stdout.flush(); time.sleep(0.04)
    print()
os.system('clear')
print("\033[1;36m┌────────────────────────────────────────────────────────┐\033[0m")
os.system('figlet -f slant "Lawra OS" | lolcat')
print("\033[1;36m└────────────────────────────────────────────────────────┘\033[0m")
print()
tp("\033[1;32m[+] Activating Premium Environment...\033[0m")
time.sleep(1)
tp("\033[1;35m🚀 Hi Users! Enjoy your Lawra OS experience.\033[0m")
tp("\033[1;33m📢 Join our official channel for updates: https://t.me/your_telegram_channel\033[0m")
print()
print("\033[1;32m👉 Please enter your Name to register your Lawra OS:\033[0m")
user_name = input("✍️ Name: ")

bashrc_content = f"""
clear
echo -e "\\e[1;32m   [⚡] Disk usage: 88% | U44G of T50G\\e[0m"
echo -e "\\e[1;36m┌────────────────────────────────────────────────────────┐\\e[0m"
figlet -f slant "  {user_name}" | lolcat
echo -e "\\e[1;36m│                                         [📟] Lawra OS  │\\e[0m"
echo -e "\\e[1;36m└────────────────────────────────────────────────────────┘\\e[0m"
echo -e "\\e[1;32m[🗓️] \$(date +'%H:%M:%S – %p') | \$(date +'%Y-%b-%a – %d')\\e[0m"
echo ""
PS1=" \\e[1;36m┌─[\\e[1;33mLawra OS\\e[1;32m⚡\\e[1;33m{user_name}\\e[1;36m]─[\\e[1;32m~\\e[1;36m]\\n └─────❯❯❯ \\e[0m"
"""
with open(os.path.expanduser('~/.bashrc'), 'w') as f: f.write(bashrc_content)
print()
tp("\033[1;32m✅ Setup successfully completed! Restarting Termux...\033[0m")
time.sleep(2)
EOF

python lawra.py
rm lawra.py
source ~/.bashrc
