Vagrant.configure("2") do |config| #Configuro il Vagrantfile versione 2

  config.vm.box = "bento/debian-12" # creo la box con ISO Debian

  # Risorse comuni
  config.vm.provider "virtualbox" do |vb| #Inserisco il provider ossia VirtualBox. Stessa configurazione per entrambe le VM
    vb.memory = 1024
    vb.cpus = 1
  end

  # Copia ping_pong.sh dentro entrambe le VM
  config.vm.provision "file", source: "ping_pong.sh", destination: "/home/vagrant/ping_pong.sh"

  # NODE 1
  config.vm.define "node1" do |node1| # Dichiaro il primo nodo (prima VM) e lo chiamo node1
    node1.vm.hostname = "node1" # Inserisco nome host a VM per riconoscerla
    node1.vm.provider "virtualbox" do |vb| #Inserisco nome Debian-Node1 per non avere nome casuale su VirtualBox
      vb.name = "Debian-Node1"
    end
    node1.vm.provision "shell", path: "provision.sh" #Chiamo il provisioner, che risulta uno script in shell
  end

  # NODE 2
  config.vm.define "node2" do |node2| # Mi comporto allo stesso modo per il secondo nodo, la seconda VM
    node2.vm.hostname = "node2"
    node2.vm.provider "virtualbox" do |vb|
      vb.name = "Debian-Node2"
    end
    node2.vm.provision "shell", path: "provision.sh"
  end

end