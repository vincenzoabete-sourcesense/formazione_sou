 # Oracolo del sistemista 



Questo progetto si compone di tre file: Vagrantfile, provisioner.sh e oracolo.sh
In particolare crea una VM con Vagrant ed esegue uno script che presenta una frase da sistemista randomica.


- Il Vagrantfile installa dal repository di Canonical l’immagine di Ubuntu
- Usa come provider VirtualBox e gli assegna 1 GB di RAM e una CPU
- Effettuiamo provisioning e viene eseguito provision.sh
- Il provision.sh permette di copiare lo script oracolo.sh dalla cartella condivisa (/vagrant) in /usr/local/bin e lo rende eseguibile

Lo script oracolo.sh crea un’array composto da 10 frasi da sistemista

``` bash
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
``` 

- Viene stampato il titolo del programma 
- Viene stampata una frase casuale


``` bash
echo "  ${RESPONSI[RANDOM % ${#RESPONSI[@]}]}"
``` 

- Viene preso un numero casuale da 0 a 32767
- Consideriamo il numero di valori presenti nell’array ```#RESPONSI[@]```
- Viene preso il resto della divisione per 10: un numero da 0 a 9
- Viene presa la frase corrispettiva al numero ottenuto in precedenza


