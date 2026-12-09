 #  A simple address database 

```declare -A address``` -> permette di dichiarare un array associativo, cioè una tabella che collega dei nomi (le chiavi) a dei valori. <br> 
In particolare, viene dichiarata la variabile address di tipo array associativo



- In questo caso il nome di una persona è la chiave e l'indirizzo il valore

``` bash
address[Charles]="414 W. 10th Ave., Baltimore, MD 21236"
address[John]="202 E. 3rd St., New York, NY 10009"
address[Wilma]="1854 Vermont Ave, Los Angeles, CA 90023"
```

Viene inserito dentro ogni array associativo l'indirizzo di una determinata persona. Address è l'array associativo, il nome è la chiave, e il valore la stringa contenente l'indirizzo

``` bash
echo "Charles's address is ${address[Charles]}."
# Charles's address is 414 W. 10th Ave., Baltimore, MD 21236.
echo "Wilma's address is ${address[Wilma]}."
# Wilma's address is 1854 Vermont Ave, Los Angeles, CA 90023.
echo "John's address is ${address[John]}."
# John's address is 202 E. 3rd St., New York, NY 10009.
```

Viene stampato il valore associato ad ogni chiave, richiamando ogni coppia chiave-valore ```${address[Charles]}```

``` bash
echo "${!address[*]}" 
```

```${address[*]}``` dà tutti i valori, in questo caso gli indirizzi, quindi negandolo (!), si ottengono tutte le chiavi ossia la lista dei nomi <br> Charles John Wilma
