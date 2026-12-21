# Esercizio 9 - Portscanner con processi in parallelo

# Traccia

PORTSCANNER: Supponiamo di avere 2 VM sul vostro laptop che riescano a "vedersi" lato rete. Scrivere uno script Bash che si comporti come un "port scanner" per capire quali porte TCP sono in ascolto sull'altra VM. E' richiesto di farlo tramite un ciclo che invochi il comando nc (NetCat) e non usando l'apposita feature di tale comando. E' inoltre gradita la customizzazione dell'ip/host target e del range di porte da linea di comando tramite argomenti e relativa sanificazione dell'input. <br> <br>


``` set -uo pipefail ```
1. set -u permette di valutare se manca un argomento allo script eseguito
2. set -o pipefail fa fallire la pipe se uno qualsiasi dei suoi comandi non dà codice d'uscita uguale a zero




Lo script utilizza una funzione usage che indica all'utente il modo corretto di lanciare il programma (TARGET, START_PORT, END_PORT)

``` bash 
# Funzione che mostra le istruzioni di utilizzo
usage() {
    echo "Utilizzo: $0 <TARGET> <START_PORT> <END_PORT>"
    echo "Esempio: $0 192.168.3.112 1 100"
}
```

Nel caso di eventuali dubbi, si può lanciare lo script seguito dai parametri -h, --help e ricevere le informazioni della funzione usage, creando una modalità stile "man"

``` bash 
# Informazioni per help
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    echo "Ecco le informazioni da seguire per eseguire lo script"
    usage
fi
```

# Primo controllo


``` bash
# Controlla che siano stati inseriti esattamente 3 argomenti
if (( $# != 3 )); then
    echo "Devi inserire esattamente tre parametri validi"
    exit 1
fi
```

Questo controllo permette di bloccare l'esecuzione dello script nel caso in cui non vengano passati esattamente 3 argomenti. <br>
```$#``` infatti prende il numero degli argomenti passati allo script

---

Abbiamo tre argomenti da passare allo script ossia l'indirizzo IP/host target, la prima porta del range e l'ultima porta, assegnando ad ogni variabile in questione la sua corrispettiva variabile posizionale

``` bash
TARGET="$1"
START_PORT="$2"
END_PORT="$3"
```
Le variabili START_PORT ed END_PORT verranno assegnate successivamente, quando inizierà il controllo delle porte

# Secondo controllo 

1. Viene effettuato un controllo sull'indirizzo IP, usando la regex dell'esercizio precedente, che considera i quattro ottetti e i quattro intervalli (0-99, 100-199, 200-249, 250-255). Se l'indirizzo non rispetta il pattern, stampa messaggio d'errore
2. Viene controllato anche host target, andando a considerare la presenza di lettere nella prima parola e l'eventualità della presenza di altre due parole successive (esempio: debian, debian.localdomain, www.debian.com)


``` bash

if ! [[ "$TARGET" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ || "$TARGET" =~ ^([a-zA-Z]+(\.[a-zA-Z]+){0,2})$  ]]; then
    echo "Indirizzo IP/Host target non valido"
    exit 1
fi
```

# Terzo controllo

Effettuiamo un ping sul TARGET per capire se è raggiungibile o meno, altrimenti non effettuiamo la scansione delle porte

- c 1 -> un solo pacchetto ICMP inviato
- W 1 -> indica il tempo massimo di attesa della risposta (1 secondo) 


``` bash
if ! ping -c 1 -W 1 "$TARGET" &>/dev/null; then
    echo "Errore: il target $TARGET non è raggiungibile"
    exit 1
fi
```


# Quarto controllo

In questo secondo controllo, se la porta iniziale e quella finale, non presentano cifre (una o più), ma altri caratteri, viene notificato di inserirle

``` bash
if ! [[ "$START_PORT" =~ ^[0-9]+$ && "$END_PORT" =~ ^[0-9]+$ ]]; then
    echo "Errore: devi inserire porte con valori interi positivi"
    exit 1
fi
```

Considero le porte con notazione decimale per avviarle anche con lo zero davanti. Bash considera la notazione ottale

``` bash 
START_PORT=$((10#$START_PORT))
END_PORT=$((10#$END_PORT))
```

### ALTERNATIVA COMMENTATA

Considero la seguente regex per prendere come prima cifra 1-9, escludendo qualsiasi zero iniziale e qualsiasi cifra successiva nel momento in cui inserisco le porte come argomenti. Ottengo messaggio d'errore se proviamo a lanciare porta con zero davanti.

``` bash 
if ! [[ "$START_PORT" =~ ^[1-9][0-9]*$ && "$END_PORT" =~ ^[1-9][0-9]*$ ]]; then
    echo "Errore: inserisci numeri interi positivi senza zero iniziale"
    exit 1
fi
```

# Quinto controllo

Se le porte non entrano nel range da 1 a 65535 (16 bit - header pacchetto TCP), viene notificato l'errore

``` bash
if (( START_PORT < 1 || END_PORT > 65535 )); then
    echo "Errore: le porte devono essere comprese tra 1 e 65535"
    exit 1
fi
```

# Sesto controllo

Se la porta iniziale è maggiore di quella finale (nel range considerato), viene notificato un errore

``` bash
if (( START_PORT > END_PORT )); then 
    echo "Errore: la porta iniziale deve essere minore o uguale alla porta finale"
    exit 1
fi
```



# Ciclo con NetCat (Processi in parallelo)

``` bash 
for (( p=START_PORT; p<=END_PORT; p++ )); do
    echo "$p"
done | xargs -P 50 -I {} bash -c '
    if nc -w 1 "$1" "$2" &>/dev/null; then
        echo "Porta $2 APERTA"
    fi
' _ "$TARGET" {}

```

- Eseguiamo il ciclo delle porte, una alla volta con incremento, e viene passata la porta in input come argomento ad xargs
- La porta corrente viene inserita nel segnaposto indicato {}
- Vengono fatti partire 50 processi in parallelo mediante il parametro -P
- bash -c '<codice>' permette di aprire una shell, eseguendo il codice all'interno degli apici
- ```nc -w 1``` tenta una connessione TCP verso la porta, con un timeout di un secondo: se la connessione non riesce entro quel tempo, il tentativo viene abbandonato
- ```&> /dev/null``` scarta sia l'output che i messaggi di errore di **nc**, così il risultato finale resta pulito
- Nella parte finale del codice, vengono passati i parametri per eseguire NetCat. _ = $0, $TARGET=$1 e {} è il placeholder delle porte
- Lo script stampa soltanto le porte aperte, in base al codice di uscita di **nc** (0 = connessione riuscita)
- Utilizzare parametro -G 1 al posto di -w 1 per inserire il timeout su MacOS 

# Output finale

Lo script è stato testato su una VM Rocky Linux 9, il target è stata una VM Debian

``` bash
./portscanner.sh 192.168.3.112 1 100
Porta 22 APERTA
```






