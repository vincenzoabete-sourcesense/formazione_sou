#!/bin/bash

# Assegna gli argomenti alle variabili
TARGET="$1"
START_PORT="$2"
END_PORT="$3"


# Controlla che siano stati inseriti esattamente 3 argomenti
if (( $# != 3 )); then
    echo "Devi inserire esattamente tre parametri validi"
    exit 1
fi

# Controlla se la porta iniziale e finale presentino cifre e non altri caratteri, altrimenti errore
if ! [[ "$START_PORT" =~ ^[0-9]+$ && "$END_PORT" =~ ^[0-9]+$ ]]; then
    echo "Devi inserire numeri interi positivi"
    exit 1
fi

# Controlla se il target rispetti le regex menzionate, altrimenti errore
if ! [[ "$TARGET" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ || "$TARGET" =~ ^([a-zA-Z]+(\.[a-zA-Z]+)?)$  ]]; then
    echo "Indirizzo IP/Host target non valido"
    exit 1
fi



# Controlla se le porte rispettino il range 1-65535, 16 bit
if (( START_PORT < 1 || END_PORT > 65535 )); then
    echo "Le porte devono essere tra 1 e 65535"
    exit 1
fi

# La porta iniziale deve essere minore o uguale di quella terminale
if (( START_PORT > END_PORT )); then 
    echo "La porta iniziale deve essere minore o uguale alla porta finale"
    exit 1
fi

# Scansiona le porte in ingresso, una alla volta, lanciando il comando NetCat, conoscendo IP/Host target e porta
for (( p=START_PORT; p<=END_PORT; p++ )); do
    if nc -w 1  "$TARGET" "$p" < /dev/null &> /dev/null; then
        echo "Porta $p APERTA"
    fi
done

exit 0