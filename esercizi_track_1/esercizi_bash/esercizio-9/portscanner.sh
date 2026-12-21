#!/bin/bash

#Serve per debug
set +x
#set -u -> in caso di errori, avvisa quale parametro manca; -o pipefail -> la pipe fallisce se uno qualsiasi dei suoi comandi non dà codice d'uscita uguale a zero
set -uo pipefail


# Funzione che mostra le istruzioni di utilizzo
usage() {
    echo "Utilizzo: $0 <TARGET> <START_PORT> <END_PORT>"
    echo "Esempio target 1: $0 192.168.3.112 1 100"
    echo "Esempio target 2: $0 www.debian.com 1 100"
}

# Informazioni per help
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    echo "Ecco le informazioni da seguire per eseguire lo script"
    usage
    exit 0
fi

# Controlla che siano stati inseriti esattamente 3 argomenti
if (( $# != 3 )); then
    echo "Devi inserire esattamente tre parametri validi"
    usage
    exit 1
fi

# Controlla se il target rispetti la regex menzionata, altrimenti errore
if ! [[ "$1" =~ ^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9]?[0-9])$ || "$1" =~ ^([a-zA-Z]+(\.[a-zA-Z]+){0,2})$ ]]; then
    echo "Indirizzo IP/Host target non valido"
    exit 1
fi



# Verifica la raggiungibilità del target tramite ping
if ! ping -c 1 -W 1 "$1" &>/dev/null; then
    echo "Errore: il target $1 non è raggiungibile"
    exit 1
fi

# Controlla se la porta iniziale e finale presentino cifre e non altri caratteri, altrimenti errore
# Bisogna inserire valori interi positivi
# Questa regex non prende gli zero iniziali
if ! [[ "$2" =~ ^[1-9][0-9]*$ && "$3" =~ ^[1-9][0-9]*$ ]]; then
    echo "Errore: inserisci numeri interi positivi senza zero iniziale"
    exit 1
fi

# Controlla se le porte rispettino il range 1-65535, 16 bit
if (( $2 < 1 || $3 > 65535)); then
    echo "Errore: le porte devono essere comprese tra 1 e 65535"
    exit 1
fi

# La porta iniziale deve essere minore o uguale di quella terminale
if (( $2 > $3 )); then
    echo "Errore: la porta iniziale deve essere minore o uguale alla porta finale"
    exit 1
fi

#Assegno le variabili
TARGET=$1
START_PORT=$2
END_PORT=$3


# Scansiona le porte in ingresso, una alla volta, lanciando il comando NetCat, conoscendo IP/Host target e porta
# Stampo la porta corrente che diventerà l'input di xargs
# Passo la porta come argomento tramite xargs e la inserisco nel segnaposto {}, -P esegue 50 processi in parallelo
# bash -c "" -> viene eseguito il codice bash specificato sotto come stringa
# $1 è IP/Host target, $2 è porta
# _ = $0, $IP/Host target=$1, {}= qui c'è il numero della porta
# Per far girare il programma su MacOS, utilizzare parametro -G 1
# Per far girare il programma su MacOS, utilizzare parametro -w 1

for (( p=START_PORT; p<=END_PORT; p++ )); do
    echo "$p"
done | xargs -P 50 -I {} bash -c '
    if nc -G 1 "$1" "$2" &>/dev/null; then
        echo "Porta $2 APERTA"
    fi
' _ "$TARGET" {}

exit 0
