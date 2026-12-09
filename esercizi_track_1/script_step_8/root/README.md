 # Am I root? 

- ```#!/bin/bash``` -> questa è lo shebang e dice al sistema di eseguire lo script con bash
- ``` ROOT_UID=0 ``` -> Inserisco valore 0 dentro variabile ROOT_UID in quanto il root ha UID pari a zero
- Eseguo il confronto tra due variabili: se la variabile $UID che contiene l’UID dell’utente corrente è uguale alla variabile impostata prima ROOT_UID pari a zero allora stampo il messaggio <br>
```if [ "$UID" -eq "$ROOT_UID" ]```

``` bash
then
  echo "You are root."
else
  echo "You are just an ordinary user (but mom loves you just the same)."
fi
```

- Se il test è andato a buon fine, viene stampato il messaggio: “sei root”,  dal momento che l'utente che lancia lo script ha UID=0, altrimenti si è un utente normale con un altro UID

- ``` exit 0 ``` -> termina script con codice d’uscita zero, che significa “successo”. Tutto il codice che viene dopo non viene eseguito

Nel secondo codice proposto che non viene eseguito, viene proposta un’alternativa


``` bash
ROOTUSER_NAME=root
username=`id -nu`
```

- Nella variabile username, viene salvato il risultato del comando ```id -nu``` che prende il nome dell’utente corrente
- Se le due stringhe coincidono root=root allora si è utente root, altrimenti un utente normale
``` bash
if [ "$username" = "$ROOTUSER_NAME" ]
```

