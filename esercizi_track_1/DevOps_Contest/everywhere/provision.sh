#!/bin/bash
# La riga sopra (shebang) indica di eseguire lo script con bash

# Ferma lo script al primo errore, così i problemi non passano inosservati
set -e


# copia lo script oracolo.sh dalla cartella condivisa (/vagrant) in /usr/local/bin
# lo rinomina "oracolo" e con -m 755 lo rende eseguibile da tutti gli utenti
install -m 755 /vagrant/oracolo.sh /usr/local/bin/oracolo




