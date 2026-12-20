#!/bin/bash

# Se qualche comando fallisce, script non va avanti
set -e 

# Scarica dal repository l'elenco aggiornato dei pacchetti disponibili
apt-get update 

#Installa Docker dal repository di Debian, dove il pacchetto si chiama docker.io
apt-get install -y docker.io 

#Viene abiitato il servizio fin da subito e anche al riavvio
systemctl enable --now docker 

# Viene scaricata l'immagine ealen/echo-server, l'ultima disponibile
docker pull ealen/echo-server:latest 

