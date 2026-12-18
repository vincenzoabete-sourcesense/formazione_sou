#!/bin/bash

NODE1="node1" # Creo variabile NODE1 con nome della prima VM
NODE2="node2" # Creo variabile NODE2 con nome della seconda VM

IMAGE="ealen/echo-server:latest" # In IMAGE inserisco immagine del container che ha scaricato il provisioner
CONTAINER="echo-server" # Do un nome al container
HOST=$(hostname) # Inserisco nella variabile HOST il nodo in esecuzione

# Avvio iniziale su NODE 1
# docker run -d: il container viene avviato e viene fatto girare in background
# Viene inserito il nome dato al container 
# Viene collegata la porta 8080 della VM alla porta 80 del container
# $IMAGE è l'immagine da usare
if [ "$HOST" == "$NODE1" ]; then # Se HOST è uguale al primo nodo, fai partire il container
    sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
fi

# Migrazione continua
while true; do

    sleep 60 #aspetta 60 secondi

    echo "Migrazione NODE 1 -> NODE 2" # Messaggio output

    if [ "$HOST" == "$NODE1" ]; then # Se HOST è uguale a node1
        sudo docker rm -f $CONTAINER # Ferma e cancella il container da node 1 
    elif [ "$HOST" == "$NODE2" ]; then # Se HOST è uguale a node2
        sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE # Eseguo il container presente in node2 con lo stesso comando usato prima
    fi

    sleep 60 #Aspetta 60 secondi

    echo "Migrazione NODE 2 -> NODE 1" # Stampa output nuovo 

    if [ "$HOST" == "$NODE2" ]; then # Se HOST è uguale a node2
        sudo docker rm -f $CONTAINER # Ferma ed elimina container nella seconda VM
    elif [ "$HOST" == "$NODE1" ]; then # Se HOST è uguale a node1
        sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE # Fai ripartire Nodo 1, prima VM con container per ripartire da capo

    fi

done