#!/bin/bash

# Creo variabile NODE1 con nome della prima VM
# Creo variabile NODE2 con nome della seconda VM
NODE1="node1" 
NODE2="node2" 

# In IMAGE inserisco immagine del container che ha scaricato il provisioner
IMAGE="ealen/echo-server:latest" 

# Do un nome al container
CONTAINER="echo-server" 

# Avvio iniziale su NODE 1
# Avvio nodo 1 con Vagrant, utilizzo parametro -c per lanciare automaticamente Docker. 
# docker run -d: il container viene avviato e viene fatto girare in background
# Viene inserito il nome scelto al container 
# Viene collegata la porta 8080 della VM alla porta 80 del container
# $IMAGE è l'immagine da usare

echo "AVVIO INIZIALE DEL PRIMO CONTAINER SU NODE1"
vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" 

# Migrazione continua, ciclo all'infinito se non terminato
while true; do

    #aspetta 60 secondi
    sleep 60 

    # Messaggio output
    echo "Migrazione NODE 1 -> NODE 2" 

    # Ferma e cancella il container da node 1 
    vagrant ssh $NODE1 -c "sudo docker rm -f $CONTAINER" 

    # Eseguo il container presente in node2 con lo stesso comando usato prima
    vagrant ssh $NODE2 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" 

    #Aspetta 60 secondi
    sleep 60 

    # Stampa output nuovo 
    echo "Migrazione NODE 2 -> NODE 1" 

    # Ferma ed elimina container nella seconda VM
    vagrant ssh $NODE2 -c "sudo docker rm -f $CONTAINER" 

    # Fai ripartire Nodo 1, prima VM con container per ripartire da capo
    vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" 

done
