 # Portscanner con  più processi in parallelo 

In questo esercizio bonus, siamo andati a creare una versione più efficiente del portscanner, usando una funzione che ricorda come eseguire lo script correttamente e in particolare, abbiamo eseguito lo stesso script con 50 processi in parallelo.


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
