 # Plain Variable Assignment

- ```a=879``` inserisco dentro la variabile ‘a’ il valore 879 (variabile nuda), assegnata e non referenziata. <br>
Non bisogna mettere spazio dopo l’uguale.
- Stampa: Il valore di “a” è 879 ($a variabile referenziata)
``` bash
a=879
echo "The value of \"a\" is $a."
```

```let a =16+5```, inserisco dentro alla variabile 'a' la somma dei valori 

- Stampa la stringa: “Il valore di “a” è ora 21” (variabile referenziata)

``` bash
# Assignment using 'let'
let a=16+5
echo "The value of \"a\" is now $a."
```

``` bash
# In a 'for' loop (really, a type of disguised assignment):
echo -n "Values of \"a\" in the loop are: "
for a in 7 8 9 11
do
  echo -n "$a "
done
```

- Viene stampata stringa: “I valori di “a” nel loop sono: “
- ```for a in 7 8 9 11```,  inserisco dentro alla variabile “a” una alla volta i valori menzionati
- ```echo -n “$a```  “ stampo ogni valore di 'a' senza andare da capo (parametro -n) (variabile referenziata) <br> <br>

- Anche con read, posso digitare in input il valore da inserire dentro variabile “naked”
- Stampo il valore di a usando la variabile referenziata ($a)
``` bash
# In a 'read' statement (also a type of assignment):
echo -n "Enter \"a\" "
read a
echo "The value of \"a\" is now $a."
```
