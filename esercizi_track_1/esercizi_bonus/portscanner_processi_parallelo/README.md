 # Portscanner con  più processi in parallelo 

**NOTA** 

Questo esercizio bonus sul portscanner rappresenta una versione migliorata e più efficiente del primo portscanner presente nella cartella esercizi_bash -> esercizio-9. <br> Per maggiori dettagli sul funzionamento dello script si rimanda alla suddetta cartella. <br> <br>


In questo esercizio bonus, è stata creata una funzione che ricorda come eseguire lo script correttamente e in particolare, abbiamo eseguito lo stesso script con 50 processi in parallelo.


``` bash 
# Funzione che mostra le istruzioni di utilizzo
usage() {
    echo "Utilizzo: $0 <IP> <START_PORT> <END_PORT>"
    echo "Esempio: $0 192.168.3.112 1 100"
}
```

- Ogni volta che viene richiamata questa funzione, viene ricordato all'utente, il modo corretto di lanciare lo script: nome dello script, indirizzo IP, porta iniziale e porta terminale

``` bash 
# Informazioni per help
if [[ "$1" == "-h" || "$1" == "-help" ]]; then
    echo "Ecco le informazioni da seguire per eseguire lo script"
    usage
fi
```

- Nel caso di eventuali dubbi, si può lanciare lo script seguito dai parametri -h, --help e ricevere le informazioni della funzione usage, creando una modalità stile "man"

``` set -uo pipefail ``` -> set u permette di valutare se manca un argomento allo script eseguito, mentre set -o pipefail permette di far fallire la pipe nel caso in cui uno dei suoi comandi non funzioni

``` bash 
for (( p=START_PORT; p<=END_PORT; p++ )); do
    echo "$p"
done | xargs -P 50 -I {} bash -c '
    if nc -w 1 "$1" "$2" &>/dev/null; then
        echo "Porta $2 APERTA"
    fi
' _ "$IP" {}

```

- Eseguiamo il ciclo delle porte, una alla volta con incremento, e viene passata la porta in input come argomento ad xargs
- La porta corrente viene inserita nel segnaposto indicato {}
- Vengono fatti partire 50 processi in parallelo mediante il parametro -P
- bash -c '<codice>' permette di aprire una shell, eseguendo il codice all'interno degli apici
- Nella parte finale del codice, vengono passati i parametri per eseguire NetCat. _ = $0, $IP=$1 e {} è il placeholder delle porte


# Portscanner versione 3

In portscanner_3.sh valuto sia IP che Host target, andando a considerare la presenza di lettere nella prima parola e l'eventualità della presenza di altre due parole successive (esempio: debian, debian.localdomain, www.debian.com)



``` bash 
if ! [[ "$TARGET" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ || "$TARGET" =~ ^([a-zA-Z]+(\.[a-zA-Z]+){0,2})$  ]]; then
    echo "Indirizzo IP/Host target non valido"
    exit 1
fi
```

Considero le porte con notazione decimale per avviarle anche con lo zero davanti

``` bash 
START_PORT=$((10#$START_PORT))
END_PORT=$((10#$END_PORT))
```

# Portscanner versione 4

Considero la seguente regex per prendere come prima cifra 1-9, escludendo qualsiasi zero iniziale e qualsiasi cifra successiva nel momento in cui inserisco le porte come argomenti

``` bash 
if ! [[ "$START_PORT" =~ ^[1-9][0-9]*$ && "$END_PORT" =~ ^[1-9][0-9]*$ ]]; then
    echo "Errore: inserisci numeri interi positivi senza zero iniziale"
    exit 1
fi
```
