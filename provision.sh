#!/bin/bash

set -e # Se qualche comando fallisce, script non va avanti

apt-get update # Scarica dal repository l'elenco aggiornato dei pacchetti disponibili
apt-get install -y docker.io #Installa Docker dal repository di Debian, dove il pacchetto si chiama docker.io

systemctl enable --now docker #Viene abiitato il servizio fin da subito e anche al riavvio


docker pull ealen/echo-server:latest # Viene scaricata l'immagine ealen/echo-server, l'ultima disponibile

chmod +x /home/vagrant/ping_pong.sh # Rendi eseguibile lo script