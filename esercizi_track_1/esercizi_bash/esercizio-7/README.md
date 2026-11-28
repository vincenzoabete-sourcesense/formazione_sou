# Esercizio 7

**7a) TRACCIA** <br> 

**Matchare sequenze alfabetiche di almeno un carattere, sia maiuscole che minuscole**

```egrep '^[a-zA-Z]+$' nomi.txt```

**INPUT**

``` bash
Alberto
alberto
ALBERTO
Alberto123
Ciao Alberto
.Alberto
a
 
```

- Con questo comando, vado a prendere all’interno del file nomi.txt solo le parole che presentano lettere maiuscole o minuscole escludendo tutti i termini non alfabetici
- L’ancora '^' indica l’inizio della parola e '$' la fine della parola (dall’inizio alla fine). Il carattere '+' vuol dire più occorrenze quindi la sequenza deve avere almeno un carattere, perciò viene escluso spazio vuoto dell'ultima riga

**OUTPUT**

```bash
Alberto
alberto
ALBERTO
a
```


**7b) TRACCIA** <br>

**Togliere tutte le righe di commento di uno script Bash matchando le righe che iniziano con '#'**

``` egrep -v '^#' saluto.sh ```


**INPUT**

``` bash

#Scrivi uno script che chieda il nome dell'utente e visualizzi un saluto personalizzato.


#!/bin/bash
read -p "Inserisci il nome: " nome
#Inserisco il nome da tastiera
echo "Ciao $nome!" #Stampo il saluto

```

- Il comando egrep prende tutte le righe che iniziano con '#' e il parametro '-v' va ad escluderle
- I commenti sulla stessa riga del codice non vengono eliminati, in quanto la riga non inizia con '#'

**OUTPUT**

``` bash
read -p "Inserisci il nome: " nome
echo "Ciao $nome!" #Stampo il saluto
```

```egrep -o '^[^#]+' saluto.sh```

- L’espressione regolare prende qualsiasi carattere tranne '#' (il ^ dentro le parentesi quadre vuol dire "negazione”), presente almeno una volta (+) partendo dall’inizio della riga (^).
- Il parametro '-o' stampa solo la parte trovata e non l’intera riga.
- In questo modo posso escludere tutti i commenti anche quelli sulla stessa riga del codice.

**OUTPUT**

``` bash
read -p "Inserisci il nome: " nome
echo "Ciao $nome!"
```

**7c) TRACCIA** <br>

**Matchare in un file le righe che contengono sequenze di 'a' ripetute da 3 a 6 volte**

```egrep 'a{3,6}' a_file.txt```

**INPUT**

``` bash
banana
aaaa
laaaa
casa
america
tatatatatata
baaaaaa
```

- Nella regex prendiamo il carattere 'a' ripetuto da {n,m} volte in questo caso da {3,6} volte.

**OUTPUT**

``` bash
aaaa
laaaa
baaaaaa
```

**7d) TRACCIA** <br>

**Matchare in un file tutte le righe che contengono una delle seguenti parole: apple, pear, orange**

``` egrep 'apple|pear|orange' frutta.txt ```

**INPUT**

``` bash
I like apple and orange
I dislike pear
But I like pear juice
I like also banana and pineapple
Kiwi
Mango
Grape
Strawberry
Peach
```

- Il simbolo '|' vuol dire "oppure": la riga viene trovata se contiene apple o pear o orange.

**OUTPUT**

``` bash
I like apple and orange
I dislike pear
But I like pear juice
I like also banana and pineapple
```

- Trova anche riga con pineapple, perchè apple è incluso

``` egrep -w 'apple|pear|orange' frutta.txt ```

- Inserendo il parametro '-w' (da word, "parola") trovo il pattern solo come parola intera, non come pezzo di una parola più lunga. Quindi pineapple non potrà essere preso.

**OUTPUT**

``` bash
I like apple and orange
I dislike pear
But I like pear juice

```










