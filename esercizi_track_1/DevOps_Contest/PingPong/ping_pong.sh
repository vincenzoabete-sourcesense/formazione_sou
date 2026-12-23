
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
echo "[$(date '+%H:%M:%S')] AVVIO INIZIALE DEL PRIMO CONTAINER SU NODE1"

vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE"

# Migrazione continua, ciclo all'infinito se non terminato
while true; do

    # Aspetta 60 secondi
    sleep 60

    # Messaggio output
    echo "[$(date '+%H:%M:%S')] Migrazione NODE1 -> NODE2"

    # Ferma e cancella il container da node 1
    vagrant ssh $NODE1 -c "sudo docker rm -f $CONTAINER"

    # Avvia il container su node 2
    vagrant ssh $NODE2 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE"

    echo "[$(date '+%H:%M:%S')] CONTAINER ATTIVO SU NODE2"

    # Aspetta 60 secondi
    sleep 60

    # Stampa output nuovo
    echo "[$(date '+%H:%M:%S')] Migrazione NODE2 -> NODE1"

    # Ferma ed elimina container nella seconda VM
    vagrant ssh $NODE2 -c "sudo docker rm -f $CONTAINER"

    # Riavvia il container su node 1
    vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE"

    echo "[$(date '+%H:%M:%S')] CONTAINER ATTIVO SU NODE1"

done
