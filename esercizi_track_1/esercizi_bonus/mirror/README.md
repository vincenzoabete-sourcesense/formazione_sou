 # ESERCIZIO MIRRORING

# TRACCIA 

Creare due repository e fare mirroring tra i due, in modo che il secondo repository sia un clone del primo

# SVOLGIMENTO
L’obiettivo dell’esercizio è creare un repository A, un repository B e un repository bare che fa da intermediario tra i due per lo scambio di dati e l’effettivo mirroring.

Abbiamo configurato il primo repository 

``` bash

git clone https://github.com/vincenzoabete25/Repo-1

```

Sono stati creati due file, aggiunti in staging, e pubblicati sul repository remoto.

``` bash
echo "Il mio animale preferito è il gatto" > animali.txt

echo "La mia città preferita è Parigi" > citta.txt

git add .

git commit -m "Aggiunti file animali e citta"

git push origin main

```


- E’ stata creata una copia bare del primo repository.
- Aggiunto remoto relativo al secondo repository. 
- Configurato il mirroring completo sul repository 2 

``` bash
git clone --mirror https://github.com/vincenzoabete25/Repo-1
git remote add backup https://github.com/vincenzoabete25/Repo-2
git push --mirror backup
```

Si poteva anche creare il repository bare ed effettuare il mirroring con l’URL del secondo repository, evitando l’aggiunta del remoto.

---

# Generazione conflitto

- Abbiamo successivamente modificato da entrambi i repository il file animali.txt. 
- Creato un repository remoto repo1 
- Creato un branch conflitto e provato a fare merge
- Si genera un conflitto in quanto ci sono due modifiche allo stesso file.
- Andando a prendere una decisione univoca si risolve il conflitto







