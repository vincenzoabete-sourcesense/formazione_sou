# Esercizio 9

**TRACCIA**

PORTSCANNER: Supponiamo di avere 2 VM sul vostro laptop che riescano a "vedersi" lato rete. Scrivere uno script Bash che si comporti come un "port scanner" per capire quali porte TCP sono in ascolto sull'altra VM. E' richiesto di farlo tramite un ciclo che invochi il comando nc (NetCat) e non usando l'apposita feature di tale comando. E' inoltre gradita la customizzazione dell'ip/host target e del range di porte da linea di comando tramite argomenti e relativa sanificazione dell'input. <br> <br>

- Lo script considera i tre argomenti da passare allo script ossia l'indirizzo IP, la prima porta del range e l'ultima porta, assegnando ad ogni variabile in questione la sua corrispettiva variabile posizionale

- Inizialmente, viene effettuato un controllo sui tre argomenti che non devono essere vuoti, altrimenti viene notificato

``` bash
if [ -z "$IP" ]; then
    echo "Primo argomento vuoto"
    exit 1
fi
```

- Se la porta iniziale e quella terminale, non presentano cifre (una o più), ma altri caratteri, viene notificato di inserirle

``` bash
if ! [[ "$START_PORT" =~ ^[0-9]+$ && "$END_PORT" =~ ^[0-9]+$ ]]; then
    echo "Devi inserire numeri"
    exit 1
fi
```

- Viene effettuato un ulteriore controllo sull'indirizzo IP, usando la regex dell'esercizio precedente, che considera i quattro ottetti e i quattro intervalli (0-99, 100-199, 200-249, 250-255). Se l'indirizzo non rispetta il pattern, stampa messaggio d'errore

``` bash
if ! [[ "$IP" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ ]]; then
    echo "Indirizzo IP non valido"
    exit 1
fi
```




