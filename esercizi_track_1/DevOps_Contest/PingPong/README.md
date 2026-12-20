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
- E’ stato inserito nome Debian-Node1 per non avere nome casuale su VirtualBox
- E’ stato chiamato il provisioner che risulta uno script in shell
- Allo stesso modo, viene definito il node2

``` bash
config.vm.define "node1" do |node1| 
    node1.vm.hostname = "node1" 
    node1.vm.provider "virtualbox" do |vb| 
      vb.name = "Debian-Node1"
    end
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
echo "AVVIO INIZIALE DEL PRIMO CONTAINER SU NODE1"
sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE
``` 

- docker run -d: il container viene avviato e viene fatto girare in background
- Viene inserito il nome scelto al container 
- Viene collegata la porta 8080 della VM alla porta 80 del container
- $IMAGE è l'immagine da usare

Per poter creare il ping pong, viene eseguito un ciclo while infinito che aspetta 60 secondi tra una migrazione e l’altra (sleep 60)

``` bash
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
``` 

- Ferma ed elimina il container un nodo alla volta, per poi far partire il successivo

``` bash
echo "Migrazione NODE 1 -> NODE 2" 
vagrant ssh $NODE1 -c "sudo docker rm -f $CONTAINER" 
vagrant ssh $NODE2 -c "sudo docker run -d --name $CONTAINER -p 8080:80 $IMAGE" 
```
