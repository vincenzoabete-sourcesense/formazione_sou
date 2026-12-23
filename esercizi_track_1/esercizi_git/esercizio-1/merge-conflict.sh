cd Repository

# Creare il file iniziale su main

echo "Il mio animale preferito è il gatto" > animali.txt

git add .

git commit -m "Creato file animali"

git push origin main


# Creare il primo branch

git switch -c sviluppo-A

echo "Il mio animale preferito è il cane" > animali.txt

git add .

git commit -m "Modificato animale in cane"

git push -u origin sviluppo-A

# Creare il secondo branch

git switch main

git switch -c sviluppo-B

echo "Il mio animale preferito è il coniglio" > animali.txt

git add .

git commit -m "Modificato animale in coniglio"

git push -u origin sviluppo-B

# Generare il conflitto


git switch sviluppo-A

git merge sviluppo-B

# Visualizzare il conflitto

git status

cat animali.txt

# Risolvere il conflitto

vi animali.txt # Il mio animale preferito è il cane

git add animali.txt

git commit -m "Risolto merge conflict"

git push origin sviluppo-A


# Verifica finale


git status

git log --oneline --graph --all
