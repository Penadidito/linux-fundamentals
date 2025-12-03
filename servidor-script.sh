#! /bin/bash

echo "Iniciando script..."

echo "Atualizando o servidor..."
apt update -y
apt upgrade -y
echo "Servidor atualizado."

echo "Instalando apache2..."
apt install apache2 -y
echo "Apache2 instalado."

echo "Instalando unzip..."
apt install unzip -y
echo "Unzip instalado."

echo "Realizando download da aplicação no GitHub..."
cd /tmp
wget https://github.com/denilsonbonatii/linux-site-dio/archive/refs/heads/main.zip
echo "Download concluído."

echo "Descompactando..."
unzip main.zip
echo "Descompactado."

echo "Copiando os arquivos..."
cd linux-site-dio
cp -R * /var/www/html/
echo "Concluído"

echo "Site publicado com sucesso!"
