# Esercizio 9

# Traccia

PORTSCANNER: Supponiamo di avere 2 VM sul vostro laptop che riescano a "vedersi" lato rete. Scrivere uno script Bash che si comporti come un "port scanner" per capire quali porte TCP sono in ascolto sull'altra VM. E' richiesto di farlo tramite un ciclo che invochi il comando nc (NetCat) e non usando l'apposita feature di tale comando. E' inoltre gradita la customizzazione dell'ip/host target e del range di porte da linea di comando tramite argomenti e relativa sanificazione dell'input. <br> <br>

Lo script considera i tre argomenti da passare allo script ossia l'indirizzo IP, la prima porta del range e l'ultima porta, assegnando ad ogni variabile in questione la sua corrispettiva variabile posizionale

``` bash
IP="$1"
START_PORT="$2"
END_PORT="$3"
```

# Primo controllo

Inizialmente, viene effettuato un controllo sui tre argomenti che non devono essere vuoti, altrimenti viene notificato

``` bash
if [ -z "$IP" ]; then
    echo "Primo argomento vuoto"
    exit 1
fi
```

**NOTA**

``` bash
# Controlla che siano stati inseriti esattamente 3 argomenti
if (( $# != 3 )); then
    echo "Devi inserire esattamente tre parametri validi"
    exit 1
fi
```

Questo controllo permette di bloccare l'esecuzione dello script nel caso in cui non vengano passati esattamente 3 argomenti. <br>
```$#``` infatti prende il numero degli argomenti passati allo script
     

# Secondo controllo

In questo secondo controllo, se la porta iniziale e quella terminale, non presentano cifre (una o più), ma altri caratteri, viene notificato di inserirle

``` bash
if ! [[ "$START_PORT" =~ ^[0-9]+$ && "$END_PORT" =~ ^[0-9]+$ ]]; then
    echo "Devi inserire numeri interi positivi"
    exit 1
fi
```

# Terzo controllo 

Viene effettuato un ulteriore controllo sull'indirizzo IP, usando la regex dell'esercizio precedente, che considera i quattro ottetti e i quattro intervalli (0-99, 100-199, 200-249, 250-255). Se l'indirizzo non rispetta il pattern, stampa messaggio d'errore

``` bash
if ! [[ "$IP" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ ]]; then
    echo "Indirizzo IP non valido"
    exit 1
fi
```

**NOTA**

Se vogliamo inserire un host target valido al posto dell'indirizzo IP (es. debian, debian.localdomain), possiamo utilizzare questa seconda regex che fa un controllo sulle lettere, e considera facoltativo il secondo nome dopo il punto

``` bash

TARGET="$1"
if ! [[ "$TARGET" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ || "$TARGET" =~ ^([a-zA-Z]+(\.[a-zA-Z]+)?)$  ]]; then
    echo "Indirizzo IP/Host target non valido"
    exit 1
fi
```

# Quarto controllo

Se le porte non entrano nel range da 1 a 65535 (16 bit - header pacchetto TCP), viene notificato l'errore

``` bash
if (( START_PORT < 1 || END_PORT > 65535 )); then
    echo "Le porte devono essere tra 1 e 65535"
    exit 1
fi
```

# Quinto controllo

Se la porta iniziale è maggiore di quella finale (nel range considerato), viene notificato un errore

``` bash
if (( START_PORT > END_PORT )); then 
    echo "La porta iniziale deve essere minore o uguale alla porta finale"
    exit 1
fi
```

# Ciclo con NetCat

1. Il ciclo for, fa una scansione del range di porte presentato in input, andando a scansionare ogni porta singolarmente ed incrementando il ciclo
2. Viene lanciato il comando nc, passandogli l'indirizzo IP e la porta considerata in quel punto del ciclo, aprendo una connessione TCP verso quella porta
    - ```nc -w 1``` tenta una connessione TCP verso la porta, con un timeout di un secondo: se la connessione non riesce entro quel tempo, il tentativo viene abbandonato
    - ```< /dev/null``` fornisce a **nc** un input vuoto, così si chiude subito dopo la connessione invece di restare in attesa di input da tastiera
    - ```&> /dev/null``` scarta sia l'output sia i messaggi di errore di **nc**, così il risultato finale resta pulito
    - Per ogni porta dell'intervallo, lo script stampa se è APERTA o chiusa, in base al codice di uscita di **nc** (0 = connessione riuscita)

``` bash
for (( p=START_PORT; p<=END_PORT; p++ )); do
    if nc -w 1  "$IP" "$p" < /dev/null &> /dev/null; then
        echo "Porta $p APERTA"
    else
        echo "Porta $p chiusa"
    fi
done
```

# Output finale

``` bash
./portscanner.sh 192.168.3.112 20 23
Porta 20 chiusa
Porta 21 chiusa
Porta 22 APERTA
Porta 23 chiusa
```

**NOTA** 

Per avere un output più pulito, togliere il ramo else in modo da visualizzare solo la porta aperta d'interesse.




