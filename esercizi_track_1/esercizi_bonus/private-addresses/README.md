# INDIRIZZI PRIVATI

**TRACCIA**

**Matchare solo gli indirizzi privati all'interno dell'input fornito, escludendo l'indirizzo pubblico. Usare tre regex differenti per ogni range di indirizzi privati e poi creare un'unica regex in grado di matchare tutti gli indirizzi privati**

Indirizzi privati

``` bash
10.0.0.0 - 10.255.255.255
172.16.0.0 - 172.31.255.255
192.168.0.0 - 192.168.255.255
```
<br>


**INPUT**

``` Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28 ```

<br>

# Prima regex

- **La prima regex** considera gli indirizzi privati da **10.0.0.0 a 10.255.255.255**
  - Viene considerato il numero 10 come parametro fisso del primo ottetto
  - Il ' . ' come carattere iniziale del secondo, terzo e quarto ottetto
  - I quattro intervalli da 0 a 255 (0-99, 100-199, 200-249, 250-255) per gli altri tre ottetti 

- L'esecuzione del comando ```grep -E '10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){3}' private_addresses.sh``` matcha solo **10.0.0.1**

<br>

**OUTPUT**

<pre>
[vincenzo@localhost ~]$ grep -E '10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){3}' private_addresses.sh
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver <b><mark>10.0.0.1</mark></b> passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28
</pre>

<br><br>

# Seconda regex
- **La seconda regex** considera:
   - Fisso il primo ottetto con il numero 172
   - Il secondo ottetto prende gli intervalli (16-19, 20-29, 30-31)
   - I quattro intervalli, come prima, per terzo e quarto ottetto.
- Indirizzi privati considerati dalla seconda regex da **172.16.0.0 a 172.31.255.255**

- L'esecuzione del comando ```grep -E '172(\.(1[6-9]|2[0-9]|3[0-1]))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh``` matcha solo **172.16.0.5**.

<br>

**OUTPUT**
<pre>
[vincenzo@localhost ~]$ grep -E '172(\.(1[6-9]|2[0-9]|3[0-1]))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh
Il mio indirizzo è 192.168.20.4 - sto provando a pingare il mailserver 10.0.0.1 passando per il proxy <b><mark>172.16.0.5</mark></b>. Il mio indirizzo pubblico è 51.34.2.28
</pre>

<br><br>

# Terza regex

- **La terza regex**  considera gli indirizzi da **192.168.0.0 a 192.168.255.255**
    - Mantiene fissi i numeri 192 e 168 che si ripetono per i primi due ottetti
    - Schema da quattro intervalli per gli ultimi due ottetti

- L'esecuzione del comando ```grep -E '192(\.168)(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh``` matcha solo **192.168.20.4**.

<br>

**OUTPUT**
<pre>
[vincenzo@localhost ~]$ grep -E '192(\.168)(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh
Il mio indirizzo è <b><mark>192.168.20.4</mark></b>- sto provando a pingare il mailserver 10.0.0.1 passando per il proxy 172.16.0.5. Il mio indirizzo pubblico è 51.34.2.28
</pre>

<br><br>

# Regex completa
- **L'ultima regex** considera:
    - Per i primi due ottetti che sono variabili, le regex dei punti precedenti divise con operatore logico OR
    - I soliti 4 intervalli per gli ultimi due ottetti che prendono numeri da 0 a 255
- L' ultima regex considera contemporaneamente tutti gli indirizzi privati

- L'esecuzione del comando ```grep -E '(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh``` matcha tutti gli IP dell'output tranne l'indirizzo pubblico **51.34.2.28**.

<br>

**OUTPUT**
<pre>
[vincenzo@localhost ~]$ grep -E '(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}' private_addresses.sh
Il mio indirizzo è <b><mark>192.168.20.4</mark></b> - sto provando a pingare il mailserver <b><mark>10.0.0.1</mark></b> passando per il proxy <b><mark>172.16.0.5</mark></b>. Il mio indirizzo pubblico è 51.34.2.28
</pre>

<br> <br>

# Regex con lookaround

La seguente regex:

``` bash 
(?<![0-9])(10(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]))|172(\.(1[6-9]|2[0-9]|3[0-1]))|192(\.168))(\.(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])){2}(?![0-9])
```

permette di escludere falsi positivi del tipo **192.168.1.1896** e **210.0.0.1** mediante l'utilizzo di lookbehind e lookahead negativi, messi all'inizio e alla fine del pattern.

``` bash
NOTA

lookahead negativo X(?!Y) - X solo se non seguito da Y
lookbehind negativo (?<!Y)X - X solo se non preceduto da Y
```












