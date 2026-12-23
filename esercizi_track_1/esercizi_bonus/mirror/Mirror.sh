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


