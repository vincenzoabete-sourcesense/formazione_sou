 # Esercizio Ping Pong 

Sono stati creati tre file per eseguire l’esercizio: Vagrantfile, provision.sh e ping_pong.sh

# Vagrantfile

Nel Vagrantfile, viene usata l’immagine Debian e Virtual Box come provider a cui sono stati forniti 1 GB RAM e 1 CPU. Queste sono risorse comuni per entrambi i nodi

``` bash
config.vm.provider "virtualbox" do |vb| #Inserisco il provider ossia VirtualBox. Stessa configurazione per entrambe le VM
    vb.memory = 1024
    vb.cpus = 1
  end

``` 
- Viene dichiarato il primo nodo ( ossia la prima VM) e lo chiamo node1
- Viene inserito un nome host alla VM per riconoscerla
- E’ stato inserito nome Debian-Node1 per non avere nome casuale su VirtualBox
- E’ stato chiamato il provisioner che risulta uno script in shell
- Allo stesso modo, viene definito il node2

``` bash
config.vm.define "node1" do |node1| # Dichiaro il primo nodo (prima VM) e lo chiamo node1
    node1.vm.hostname = "node1" # Inserisco nome host a VM per riconoscerla
    node1.vm.provider "virtualbox" do |vb| #Inserisco nome Debian-Node1 per non avere nome casuale su VirtualBox
      vb.name = "Debian-Node1"
    end
    node1.vm.provision "shell", path: "provision.sh" #Chiamo il provisioner, che risulta uno script in shell
  end
``` 


# Provisioner

``` apt-get install -y docker.io ``` ->  Installa Docker dal repository di Debian, dove il pacchetto si chiama docker.io

```docker pull ealen/echo-server:latest``` -> Viene scaricata l'immagine ealen/echo-server, l'ultima disponibile


# Script Ping_Pong 

- Definiamo variabile per il node1 e node 2, variabile per immagine del container e diamo un nome al container 
- Inserisco nella variabile HOST il nodo in esecuzione

``` bash
NODE1="node1"
NODE2="node2"
IMAGE="ealen/echo-server:latest"
CONTAINER="echo-server"
HOST=$(hostname)
``` 

Se variabile HOST è uguale al primo nodo, viene fatto partire il container

``` bash
if [ "$HOST" == "$NODE1" ]; then 
    sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
fi
``` 

- docker run -d: il container viene avviato e viene fatto girare in background
- Viene inserito il nome dato al container 
-  Viene collegata la porta 8080 della VM alla porta 80 del container
- $IMAGE è l'immagine da usare

Per poter creare il ping pong, viene eseguito un ciclo while infinito che aspetta 60 secondi tra una migrazione e l’altra (sleep 60)

``` bash
while true; do

    sleep 60

    echo "Migrazione NODE 1 -> NODE 2"

    if [ "$HOST" == "$NODE1" ]; then
        sudo docker rm -f $CONTAINER
    elif [ "$HOST" == "$NODE2" ]; then
        sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
    fi

    sleep 60

    echo "Migrazione NODE 2 -> NODE 1"

    if [ "$HOST" == "$NODE2" ]; then
        sudo docker rm -f $CONTAINER
    elif [ "$HOST" == "$NODE1" ]; then
        sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
    fi

done
``` 

- Ferma ed elimina il container un nodo alla volta, per poi far partire il successivo

Il secondo script permette di effettuare il ping pong in automatico, lanciando soltanto lo script da terminale

``` bash

vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE"
vagrant ssh $NODE1 -c "sudo docker rm -f $CONTAINER"

```
