#!/bin/bash
# La riga sopra (shebang) indica di eseguire lo script con bash
# Oracolo del sistemista: stampa un responso a caso sul terminale.

# Creo un array (una lista) di nome RESPONSI con tutte le frasi dell'oracolo.
# Ogni frase è un elemento, numerato da 0: la prima è RESPONSI[0], l'ultima RESPONSI[9].
# Le virgolette servono perché le frasi contengono spazi.
RESPONSI=(
  "Il tuo prossimo vagrant up andrà a buon fine. Forse."
  "Vedo nel tuo futuro un merge conflict."
  "Chi fa il backup non teme il lunedì."
  "Funziona sulla mia macchina. Ora anche sulla tua."
  "Non fare il deploy di venerdì."
  "La risposta è nei log. Lo è sempre."
  "sudo non risolve i problemi della vita."
  "Il bug che cerchi è in una riga che hai già letto tre volte."
  "Oggi è un buon giorno per un vagrant destroy."
  "Riavviare non è una soluzione. Ma spesso funziona."
)
# Fine dell'array

# Stampo una riga vuota (spazio sopra il titolo)
echo ""

# Stampo il titolo
echo "=== Oracolo del sistemista ==="

# Stampo una riga vuota (spazio tra titolo e responso)
echo ""

# Stampo un responso a caso:
#   ${#RESPONSI[@]}        -> numero di frasi nell'array (qui 10)
#   RANDOM                 -> numero casuale tra 0 e 32767
#   RANDOM % 10            -> resto della divisione per 10: un numero da 0 a 9
#   ${RESPONSI[...]}       -> la frase che si trova in quella posizione
# I due spazi iniziali servono solo a rientrare il testo
echo "  ${RESPONSI[RANDOM % ${#RESPONSI[@]}]}"

# Stampo una riga vuota (spazio sotto il responso)
echo ""
