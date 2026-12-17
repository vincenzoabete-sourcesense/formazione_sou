#!/bin/bash


# Funzione che mostra le istruzioni di utilizzo
usage() {
    echo "Utilizzo: $0 <TARGET> <START_PORT> <END_PORT>"
    echo "Esempio: $0 192.168.3.112 1 100"
}

# Informazioni per help
if [[ "$1" == "-h" || "$1" == "-help" ]]; then
    echo "Ecco le informazioni da seguire per eseguire lo script"
    usage
fi

# Controlla che siano stati inseriti esattamente 3 argomenti
if (( $# != 3 )); then
    echo "Devi inserire esattamente tre parametri validi"
    usage
    exit 1
fi

set -uo pipefail #set -u -> in caso di errori, avvisa quale parametro manca; -o pipefail -> la pipe fallisce se uno qualsiasi dei suoi comandi non dà codice d'uscita uguale a zero

# Assegna gli argomenti alle variabili
TARGET="$1"
START_PORT="$2"
END_PORT="$3"

# Controlla se la porta iniziale e finale presentino cifre e non altri caratteri, altrimenti errore
# Bisogna inserire valori interi positivi
if ! [[ "$START_PORT" =~ ^[0-9]+$ && "$END_PORT" =~ ^[0-9]+$ ]]; then
    echo "Errore: devi inserire porte con valori interi positivi"
    exit 1
fi

# Conversione esplicita in base 10
START_PORT=$((10#$START_PORT))
END_PORT=$((10#$END_PORT))

# Controlla se il target rispetti la regex menzionata, altrimenti errore
if ! [[ "$TARGET" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ || "$TARGET" =~ ^([a-zA-Z]+(\.[a-zA-Z]+){0,2})$  ]]; then
    echo "Indirizzo IP/Host target non valido"
    exit 1
fi


# Controlla se le porte rispettino il range 1-65535, 16 bit
if (( START_PORT < 1 || END_PORT > 65535 )); then
    echo "Errore: le porte devono essere comprese tra 1 e 65535"
    exit 1
fi

# La porta iniziale deve essere minore o uguale di quella terminale
if (( START_PORT > END_PORT )); then
    echo "Errore: la porta iniziale deve essere minore o uguale alla porta finale"
    exit 1
fi

# Scansiona le porte in ingresso, una alla volta, lanciando il comando NetCat, conoscendo IP/Host target e porta
for (( p=START_PORT; p<=END_PORT; p++ )); do
    echo "$p" #stampo la porta corrente che diventerà l'input di xargs
done | xargs -P 50 -I {} bash -c '                  # passo la porta come argomento tramite xargs e la inserisco nel segnaposto {}, -P esegue 50 processi in parallelo
    if nc -w 1 "$1" "$2" &>/dev/null; then          # viene eseguito il codice bash specificato come stringa
        echo "Porta $2 APERTA"                      # $1 è IP/Host target, $2 è porta
    fi
' _ "$TARGET" {} # _ = $0, $IP/Host target=$1, {}= qui c'è il numero della porta

exit 0