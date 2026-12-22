 # Esercizio 1

# TRACCIA <br>
Simulare un merge conflict tra due branch. Dare evidenza dall'intera sessione Git, l'errore riscontrato e risoluzione del conflitto.

# SVOLGIMENTO

In questo esercizio, abbiamo creato un file animali.txt in main e contestualmente, abbiamo creato due branch che andavano a modificare il contenuto del sopracitato file.

Questo ha generato un conflitto, nel momento in cui è stato fatto il git merge 

``` bash

Auto-merging animali.txt
CONFLICT (content): Merge conflict in animali.txt
Automatic merge failed; fix conflicts and then commit the result.

```

Il comando git status ci propone il seguente risultato

``` bash
On branch sviluppo-A
Your branch is up to date with 'origin/sviluppo-A'.

You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   animali.txt

no changes added to commit (use "git add" and/or "git commit -a")

```

Siamo andati a visualizzare il file animali.txt

``` bash
<<<<<<< HEAD
Il mio animale preferito è il cane
=======
Il mio animale preferito è il coniglio
>>>>>>> sviluppo-B

```

Per risolvere il conflitto, abbiamo presentato la nostra scelta:

``` bash
vi animali.txt
Il mio animale preferito è il cane
```

Dopo il commit e il push, è stato verificato lo status

``` bash
On branch sviluppo-A
Your branch is up to date with 'origin/sviluppo-A'.

nothing to commit, working tree clean
```

Infine il comando ```git log --oneline --graph --all``` ha mostrato la cronologia delle modifiche

``` bash
*   5aaaaf4 (HEAD -> sviluppo-A, origin/sviluppo-A) Risolto merge conflict
|\  
| * 0739622 (origin/sviluppo-B, sviluppo-B) Modificato animale in coniglio
* | 4c55f9a Modificato animale in cane
|/  
* 3cdb858 (origin/main, origin/HEAD, main) Creato file animali
* 7283a8c Initial commit

```







