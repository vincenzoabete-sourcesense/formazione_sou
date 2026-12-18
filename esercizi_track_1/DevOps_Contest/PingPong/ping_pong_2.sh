
#!/bin/bash

NODE1="node1" # Creo variabile NODE1 con nome della prima VM
NODE2="node2" # Creo variabile NODE2 con nome della seconda VM

IMAGE="ealen/echo-server:latest" # In IMAGE inserisco immagine del container che ha scaricato il provisioner
CONTAINER="echo-server" # Do un nome al container

# Avvio iniziale su NODE 1
# Avvio nodo 1 con Vagrant, utilizzo parametro -c per lanciare automaticamente docker. 
# docker run -d: il container e viene avviato, viene fatto girare in background
# Viene inserito il nome dato al container 
# Viene collegata la porta 8080 della VM alla porta 80 del container
# $IMAGE è l'immagine da usare
vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" 

# Migrazione continua, ciclo all'infinito se non terminato
while true; do

    sleep 60 #aspetta 60 secondi

    echo "Migrazione NODE 1 -> NODE 2" # Messaggio output

    vagrant ssh $NODE1 -c "sudo docker rm -f $CONTAINER" # Ferma e cancella il container da node 1 
    vagrant ssh $NODE2 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" # Eseguo il container presente in node2 con lo stesso comando usato prima

    sleep 60 #Aspetta 60 secondi

    echo "Migrazione NODE 2 -> NODE 1" # Stampa output nuovo 

    vagrant ssh $NODE2 -c "sudo docker rm -f $CONTAINER" # Ferma ed elimina container nella seconda VM
    vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" # Fai ripartire Nodo 1, prima VM con container per ripartire da capo

done
