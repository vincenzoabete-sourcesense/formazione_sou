# Clonare Repo-1 
git clone https://github.com/vincenzoabete25/Repo-1

cd Repo-1

# Creare due file
echo "Il mio animale preferito è il gatto" > animali.txt
echo "La mia città preferita è Parigi" > citta.txt

ls

cat animali.txt

cat citta.txt


# Salvare le modifiche e inviarle a Repo-1
git add .

git commit -m "Aggiunti file animali e citta"

git push origin main


# Creare una copia bare di Repo-1
cd ..

git clone --mirror https://github.com/vincenzoabete25/Repo-1

cd Repo-1.git


# Configurare Repo-2 e effettuare il mirroring completo
git remote add backup https://github.com/vincenzoabete25/Repo-2

git push --mirror backup


# Creo un conflitto

cd Repo-1

echo "Il mio animale preferito è il cane " > animali.txt

git add .

git commit -m " Modifica file animali" 

git push

git clone https://github.com/vincenzoabete25/Repo-2

cd Repo-2

echo "Il mio animale preferito è il leone " > animali.txt

git remote add repo1 https://github.com/vincenzoabete25/Repo-1

git fetch repo1

git switch -c conflitto origin/main

# Genero conflitto 
git merge repo1/main

vi animali.txt # Il mio animale preferito è il cane

git add .

git commit -m "Risolto il conflitto"

git push origin conflitto:main


