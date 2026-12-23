 # Esercizio Ping Pong 

Sono stati creati tre file per eseguire l’esercizio: Vagrantfile, provision.sh e ping_pong.sh

# Vagrantfile

Nel Vagrantfile, viene usata l’immagine Debian e Virtual Box come provider a cui sono stati forniti 1 GB RAM e 1 CPU. Queste sono risorse comuni per entrambi i nodi

``` bash
config.vm.box = "debian/bookworm64" 

config.vm.provider "virtualbox" do |vb| 
    vb.memory = 1024
    vb.cpus = 1
  end

``` 
- Viene dichiarato il primo nodo (ossia la prima VM) e lo chiamo node1
- Viene inserito un nome host alla VM per riconoscerla
- E’ stato chiamato il provisioner che risulta uno script in shell
- Allo stesso modo, viene definito il node2

``` bash
config.vm.define "node1" do |node1| 
    node1.vm.hostname = "node1"
    node1.vm.provision "shell", path: "provision.sh" 
  end
``` 


# Provisioner

``` apt-get install -y docker.io ``` ->  Installa Docker dal repository di Debian, dove il pacchetto si chiama docker.io

```docker pull ealen/echo-server:latest``` -> Viene scaricata l'immagine ealen/echo-server, l'ultima disponibile


# Script Ping_Pong 

- Definiamo variabile per il node1 e node 2, variabile per immagine del container e diamo un nome al container 


``` bash
NODE1="node1"
NODE2="node2"
IMAGE="ealen/echo-server:latest"
CONTAINER="echo-server"
``` 


``` bash
echo "[$(date '+%H:%M:%S')] AVVIO INIZIALE DEL PRIMO CONTAINER SU NODE1"

vagrant ssh $NODE1 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE"
``` 

- docker run -d: il container viene avviato e viene fatto girare in background
- Viene inserito il nome scelto al container 
- Viene collegata la porta 8080 della VM alla porta 80 del container
- $IMAGE è l'immagine da usare

Per poter creare il ping pong, viene eseguito un ciclo while infinito che aspetta 60 secondi tra una migrazione e l’altra (sleep 60)

``` bash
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
``` 

- Ferma ed elimina il container un nodo alla volta, per poi far partire il successivo
- La funzione date ci permette di stampare anche l'orario per visualizzare il ping-pong ogni 60 secondi

``` bash
echo "Migrazione NODE 1 -> NODE 2" 
vagrant ssh $NODE1 -c "sudo docker rm -f $CONTAINER" 
vagrant ssh $NODE2 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" 
```



OUTPUT

``` bash
[14:23:23] AVVIO INIZIALE DEL PRIMO CONTAINER SU NODE1
8313a61a9c34361bbe22e89fef326e8415bc63ca79401c96344bfe5b8b100fa8
[14:24:26] Migrazione NODE1 -> NODE2
echo-server
8e7d8da12083450fa9d980c2fab17ee373f6925753a68e7b44fd58f8f1e64427
[14:24:34] CONTAINER ATTIVO SU NODE2
[14:25:34] Migrazione NODE2 -> NODE1
echo-server
7e67931af18dd50bb23643104c26816081fd97b5f64b2376d19b314c4a5f8e4d
[14:25:40] CONTAINER ATTIVO SU NODE1
[14:26:40] Migrazione NODE1 -> NODE2
echo-server
2b2812c626ecefec7285635e76a616240999a7cb88acf4642dfdd6cc5dfe9353
[14:26:45] CONTAINER ATTIVO SU NODE2
```
