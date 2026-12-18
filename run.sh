g='\033[32;1m'
r='\033[31;1m'
y='\033[33;1m'
bold_bg='\033[41;1m'
bold_gren='\033[1;32m'
clear
cd $HOME
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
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
echo -e "\033[41;1m\033[1;32m Mohon sabar lagi run bukan stuk! \033[0m"
echo ""
cd "$SCRIPT_DIR"
chmod +x otp.sh
bash otp.sh
