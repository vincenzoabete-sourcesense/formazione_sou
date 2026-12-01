# Indirizzi privati

**INPUT**

``` Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28 ```

- La prima regex ```10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){3}``` considera gli indirizzi privati da 10.0.0.0 a 10.255.255.255, considera il 10 come parametro fisso e i quattro intervalli da 0 a 255 per gli altri tre ottetti, considerando il '.' come carattere iniziale 

- L'esecuzione del comando ```grep -E '10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){3}' private_addresses.sh``` matcha solo 10.0.0.1

```bash
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver $\color{red}{\textsf{10.0.0.1}}$ passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28
```


- La seconda regex ```172(\.(1[6-9]|2[0-9]|3[0-1]))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}``` considera fisso il primo ottetto con il numero 172, il secondo ottetto prende gli intervalli 16-19,20-29,30-31 e i quattro intervalli come prima per terzo e quarto ottetto.
- Indirizzi privati considerati dalla seconda regex da 127.16.0.0 a 172.31.255.255










