# Indirizzi privati

**INPUT**

``` Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28 ```

- **La prima regex** considera gli indirizzi privati da **10.0.0.0 a 10.255.255.255**, prende il numero 10 come parametro fisso e i quattro intervalli da 0 a 255 (0-99, 100-199, 200-249, 250-255) per gli altri tre ottetti, considerando il '.' come carattere iniziale 

- L'esecuzione del comando ```grep -E '10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){3}' private_addresses.sh``` matcha solo 10.0.0.1

**OUTPUT**
``` bash
[vincenzo@localhost ~]$ grep -E '10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){3}' private_addresses.sh
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28
```
$\texttt{Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver }{\color{red}\texttt{10.0.0.1}}\texttt{ passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28}$

- **La seconda regex** considera fisso il primo ottetto con il numero 172, per il secondo ottetto prende gli intervalli 16-19, 20-29, 30-31 e i quattro intervalli come prima per terzo e quarto ottetto.
- Indirizzi privati considerati dalla seconda regex da **172.16.0.0 a 172.31.255.255**

- L'esecuzione del comando ```grep -E '172(\.(1[6-9]|2[0-9]|3[0-1]))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh``` matcha solo 172.16.0.5.

**OUTPUT**
``` bash
[vincenzo@localhost ~]$ grep -E '172(\.(1[6-9]|2[0-9]|3[0-1]))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28
```

- **La terza regex**  considera indirizzi da **192.168.0.0 a 192.168.255.255**, tiene fissi i numeri 192 e 168 che si ripetono per i primi due ottetti e prende schema da quattro intervalli per gli ultimi due.

- L'esecuzione del comando ```grep -E '192(\.168)(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh``` matcha solo 192.168.20.4.

**OUTPUT**
``` bash
[vincenzo@localhost ~]$ grep -E '192(\.168)(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28
```

- **L'ultima regex** considera i 4 intervalli soliti per gli ultimi due ottetti che prendono numeri da 0 a 255, per i primi due ottetti che sono variabili prendo in OR le regex dei punti precedenti
- L' ultima regex considera contemporaneamente tutti gli indirizzi privati

- L'esecuzione del comando ```grep -E '(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh``` matcha tutti gli IP dell'output tranne l'indirizzo pubblico 51.34.2.28.


**OUTPUT**
``` bash
[vincenzo@localhost ~]$ grep -E '(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28
```










