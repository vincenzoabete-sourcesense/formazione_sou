# Esercizio 8

**TRACCIA** <br> 

**Scrivere una o piu' espressioni regolari (in OR) che matchino tutti i possibili indirizzi ipv4 in decimal dottet notation** <br> <br>

**Versione 1**

``` ((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9]) ``` <br> <br>

**INPUT: ip_addresses.txt**

``` bash
0.0.0.0
255.255.255.255
192.168.1.1
10.0.0.1
127.0.0.1
8.8.8.8
1.2.3.4
9.99.100.199
200.249.250.255
172.16.254.1
100.64.0.1
224.0.0.1
```
<br>


- Per considerare tutti gli indirizzi IP, ho diviso le possibili combinazioni in intervalli: <br>

  - **Primo intervallo:** 250-255 viene rappresentato dal pattern ```25[0-5]```
  - **Secondo intervallo:** 200-249 viene rappresentato dal pattern  ```2[0-4][0-9]```
  - **Terzo intervallo:** 100-199 viene rappresentato dal pattern ```1[0-9][0-9]```
  - **Quarto intervallo:** 0-99 viene rappresentato dal pattern ```[1-9]?[0-9]```

- Il pattern```[1-9]?[0-9]``` considera facoltativo il primo range mediante il carattere '?' nel caso in cui abbiamo le cifre singole 0-9.
- Il pattern ```((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}``` considera il punto finale e ripete lo schema tre volte per completare i primi tre ottetti.
- La seconda sezione della regex è identica, ma non considera il punto finale perchè non presente nel quarto ottetto

- Il comando ```grep -E '((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])' ip_addresses.txt``` matcha tutti gli indirizzi IP del file in input <br> <br>

**Versione 2** 

```((25[0-5]|(2[0-4]|1[0-9]|[1-9])?[0-9])\.){3}(25[0-5]|(2[0-4]|1[0-9]|[1-9])?[0-9])```



- Considero i valori da 0-249 come numeri che possono avere un prefisso e un suffisso.
- Il prefisso è gestito dal pattern ```(2[0-4]|1[0-9]|[1-9])```, il suffisso è solo una cifra variabile da 0 a 9

**Esempi**

``` bash
2 -> prefisso 0, suffisso 2
25 -> prefisso 2, suffisso 5
174 -> prefisso 17, suffisso 4
```

- Considero tutti i prefissi possibili 1-9, 10-19, 20-24 tramite questo pattern ```(2[0-4]|1[0-9]|[1-9])```,  terza cifra variabile da 0 a 9.
- Il prefisso non esiste per cifre singole 0-9, per tale motivo il ‘?‘ esclude pattern ```(2[0-4]|1[0-9]|[1-9])```
- ```25[0-5]``` indica le cifre da 250 a 255, qui non posso unirle al pattern del prefisso perchè la cifra variabile non può superare il 5.
- Eseguo lo schema precedente tre volte, considerando il punto tra ogni ottetto, ripeto la sequenza per l’ultimo ottetto senza punto finale, come già visto nella prima versione.

- Il comando ```grep -E '((25[0-5]|(2[0-4]|1[0-9]|[1-9])?[0-9])\.){3}(25[0-5]|(2[0-4]|1[0-9]|[1-9])?[0-9])' ip_addresses.txt ``` matcha tutti gli indirizzi IP dell'input
