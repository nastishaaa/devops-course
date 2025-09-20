# Вихід при помилці
set -e


# 1. Оновлення пакетів

sudo apt update && sudo apt upgrade -y


# 2. Встановлення Docker

echo "Встановлення Docker..."
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io

sudo usermod -aG docker $USER


# 3. Встановлення Docker Compose

echo "Встановлення Docker Compose..."
DOCKER_COMPOSE_VERSION="2.27.0"
sudo curl -L "https://github.com/docker/compose/releases/download/v${DOCKER_COMPOSE_VERSION}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose


# 4. Встановлення Python 3.9+

echo "Встановлення Python..."
sudo apt install -y python3 python3-pip python3-venv


# 5. Встановлення Django

echo "Встановлення Django..."
pip3 install --upgrade pip
pip3 install django

echo "Встановлення завершена"
