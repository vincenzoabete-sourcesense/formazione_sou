 # Exit status 

Stampo hello, poi lanciando ```echo $?``` esce 0 perchè il comando è andato a buon fine

``` bash
echo hello
echo $?    # Exit status 0 returned because command executed successfully.
```

Lancio comando lskdf, ```echo $?``` esce valore diverso da zero quindi comando non andato a buon fine
``` bash
lskdf      # Unrecognized command.
echo $?    # Non-zero exit status returned -- command failed to execute.
```

- exit 113 ritorna valore 113 ossia errore
- Tutti i valori diversi da zero sono errore
