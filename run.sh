b='\033[34;1m'
g='\033[32;1m'
p='\033[35;1m'
c='\033[36;1m'
r='\033[31;1m'
a='\033[1;30m'
y='\033[33;1m'
n='\033[0m'
bold_bg='\033[41;1m'
bold_gren='\033[1;32m'

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
clear
cd $HOME
install_pip_package() {
local pkg="$1"
if pip show "$pkg" >/dev/null 2>&1; then
clear 
echo ""
echo -e "${r}[ ${g}✓ ${r}]${y} $pkg sudah terinstall."
sleep 2
echo ""
else
clear 
echo ""
echo -e "${r}[ ${g}x ${r}]${c} $pkg sedang menginstall."
sleep 2
pip install "$pkg"
fi
}
install_pip_package "pystyle"
install_pip_package "urllib3"
install_pip_package "bs4"
install_pip_package "requests"
install_pip_package "beautifulsoup4"
install_pip_package "phonenumbers"
install_pip_package "wcwidth"
install_pip_package "rich"
install_pip_package "pycryptodome"
install_pip_package "fake_useragent"
install_pip_package "colorama"

clear
echo ""
STOP_FLAG=0
bar() {
local frames=(
"[\e[1;91m■\e[0m□□□□□□□□□]"
"[\e[1;92m■■\e[0m□□□□□□□□]"
"[\e[1;93m■■■\e[0m□□□□□□□]"
"[\e[1;94m■■■■\e[0m□□□□□□]"
"[\e[1;95m■■■■■\e[0m□□□□□]"
"[\e[1;96m■■■■■■\e[0m□□□□]"
"[\e[1;97m■■■■■■■\e[0m□□□]"
"[\e[1;92m■■■■■■■■\e[0m□□]"
"[\e[1;93m■■■■■■■■■\e[0m□]"
"[\e[1;94m■■■■■■■■■■\e[0m]"
)
while [ "$STOP_FLAG" -eq 0 ]; do
for f in "${frames[@]}"; do
[ "$STOP_FLAG" -ne 0 ] && break
printf '\r%b \033[41;1m\033[1;32m Mohon sabar lagi run bukan stuk! \033[0m ' "$f" >&2
sleep 0.05
done
done
}
START_TS=$(date +%s)
bar &
BAR_PID=$!

(
  sleep 20
  STOP_FLAG=1
  kill "$BAR_PID" 2>/dev/null
  wait "$BAR_PID" 2>/dev/null
  printf '\r\033[K' >&2
) &
WATCHER_PID=$!

cd "$SCRIPT_DIR"
chmod +x otp.sh
bash otp.sh

kill "$WATCHER_PID" 2>/dev/null
wait "$WATCHER_PID" 2>/dev/null

STOP_FLAG=1
kill "$BAR_PID" 2>/dev/null
wait "$BAR_PID" 2>/dev/null
printf '\r\033[K' >&2
