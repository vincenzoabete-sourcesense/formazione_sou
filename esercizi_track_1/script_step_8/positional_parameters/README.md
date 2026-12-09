 # Positional parametes 

- Imposto variabile ```MINPARAMS``` a 10
- Stampo spazio vuoto all’inizio e alla fine con il comando ```echo```
- Stampo il nome dello script grazie al parametro ‘$0’ che prende la variabile posizionale 0 ossia il nome dello script che viene eseguito con il percorso
Nel caso specifico, viene stampato proprio ```“./scriptname”```
- Stampo solo il nome dello script senza percorso grazie al comando ```basename```
- Se variabile posizionale 1 è presente, allora stampala, stesso discorso per le altre variabili
  
``` bash
if [ -n "$1" ]              # Tested variable is quoted.
then
 echo "Parameter #1 is $1"  # Need quotes to escape #
fi 
```

- I parametri >9 devono essere inclusi nelle parentesi graffe e quindi ${10}
``` bash
if [ -n "${10}" ]  # Parameters > $9 must be enclosed in {brackets}.
then
 echo "Parameter #10 is ${10}"
fi 
```

- Stampo tutti gli argomenti passati in input grazie al parametro “$*” in un’unica stringa

- Se il numero degli argomenti è inferiore a MINPARAMS=10, stampa stringa che dice di inserire almeno 10 argomenti

``` bash
if [ $# -lt "$MINPARAMS" ]
then
  echo
  echo "This script needs at least $MINPARAMS command-line arguments!"
fi 
```

- ```exit 0 ```chiude lo script e e comunica al sistema che è terminato con successo (codice 0)
