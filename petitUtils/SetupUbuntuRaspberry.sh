

sudo systemctl stop unattended-upgrades.service
sudo dpkg --configure -a


echo "====OS===="
cat /etc/os-release
echo "====KERNEL===="
uname -r
echo "====CPU ARCHITECTURE===="
uname -m 
echo "====SECURITY UPDATES===="
sudo apt list --upgradable 2> /dev/null

getent hosts ubuntu.com

sudo apt update;
sudo apt install -y curl ibus ibus-mozc;

echo "ここからVSCODEいれる"
sudo apt install -y wget gpg
# キーをダウンロードして変換
wget -qO- https://packages.microsoft.com/keys/microsoft.asc \
    | gpg --dearmor > microsoft.gpg
#キーを適切なディレクトリに配置
sudo install -D -o root -g root -m 644 microsoft.gpg /usr/share/keyrings/microsoft.gpg
# 一時ファイルを削除
rm -f microsoft.gpg

echo "Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64,arm64,armhf
Signed-By: /usr/share/keyrings/microsoft.gpg" \
    | sudo tee /etc/apt/sources.list.d/vscode.sources

sudo apt update;
sudo apt install -y code

code --version

#そしてrebootして、Win Spaceで日本語入力できることを確かめる

