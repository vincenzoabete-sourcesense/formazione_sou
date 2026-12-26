 # ESERCIZIO MIRRORING

# TRACCIA 

Creare due repository e fare mirroring tra i due, in modo che il secondo repository sia un clone del primo. Successivamente creare una situazione di conflitto 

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

# Conflitto

- Vado a modificare il file animali.txt sia dal primo repo che dal secondo
- Aggiungo il remoto sul primo repository ``` git remote add backup https://github.com/vincenzoabete25/Repo-2 ```
- Eseguo la merge ed ottengo il conflitto

``` bash
git merge backup/main #Messaggio di conflitto perchè due modifiche diverse allo stesso file

```
- Vado a risolvere il conflitto abortendo il merge ``` git merge --abort ```
- Forzo il comando di push per mantenere la modifica fatta sul primo repo ``` git push --force backup main ```

E' possibile forzare il comando git push anche nel momento in cui viene modificato il remoto, e il repo locale resta indietro di un passo, in questo modo si possono inviare le modifiche che si vogliono apportare.

``` bash
git push 

To https://github.com/vincenzoabete25/Repo-1
 ! [rejected]        main -> main (fetch first)
error: failed to push some refs to 'https://github.com/vincenzoabete25/Repo-1'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally. This is usually caused by another repository pushing
hint: to the same ref. You may want to first integrate the remote changes
hint: (e.g., 'git pull ...') before pushing again.
hint: See the 'Note about fast-forwards' in 'git push --help' for details.
```

``` git push --force origin main ``` invia sul remoto le modifiche fatte in locale






