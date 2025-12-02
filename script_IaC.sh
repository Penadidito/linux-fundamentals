#!/bin/bash

echo "Iniciando script..."

echo "Criando diretórios..."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Diretórios criados!"

echo "Criando grupos..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Grupos criados!"

echo "Atribuindo os grupos nas pastas e ajustando as permissões..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 777 /publico
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

echo "Concluído!"

echo "Criando usuários..."

useradd carlos -c "Carlos" -m -p $(openssl passwd Senha123) -G GRP_ADM
useradd maria -c "Maria" -m -p $(openssl passwd Senha123) -G GRP_ADM
useradd joao -c "João" -m -p $(openssl passwd Senha123) -G GRP_ADM

useradd debora -c "Débora" -m -p $(openssl passwd Senha123) -G GRP_VEN
useradd sebastiana -c "Sebastiana" -m -p $(openssl passwd Senha123) -G GRP_VEN
useradd roberto -c "Roberto" -m -p $(openssl passwd Senha123) -G GRP_VEN

useradd josefina -c "Josefina" -m -p $(openssl passwd Senha123) -G GRP_SEC
useradd amanda -c "Amanda" -m -p $(openssl passwd Senha123) -G GRP_SEC
useradd rogerio -c "Rogério" -m -p $(openssl passwd Senha123) -G GRP_SEC

echo "Usuários criados!"

echo "Script finalizado!"
