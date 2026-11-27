# Esercizio 7

7a) TRACCIA <br> 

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
 (Qui c’è uno spazio vuoto)
```

- Con questo comando, vado a prendere all’interno del file nomi.txt solo le parole che presentano lettere maiuscole o minuscole escludendo tutti i termini non alfabetici
- L’ancora ^ indica l’inizio della parola e $ la fine della parola (dall’inizio alla fine). Il carattere + vuol dire più occorrenze quindi la sequenza deve avere almeno un carattere

**OUTPUT**

```bash
Alberto
alberto
ALBERTO
a
```






