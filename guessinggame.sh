#!/usr/bin/env bash
# File: guessinggame.sh

# Retourne le nombre de fichiers du répertoire courant
function count_files {
  ls -p | grep -v / | wc -l
}

nb_files=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire courant ?"

while [[ $guess -ne $nb_files ]]
do
  read -p "Entrez votre estimation : " response

  # Vérifie que la réponse est bien un nombre entier
  if [[ ! $response =~ ^[0-9]+$ ]]
  then
    echo "Merci d'entrer un nombre entier positif."
  elif [[ $response -lt $nb_files ]]
  then
    guess=$response
    echo "Trop bas ! Essayez encore."
  elif [[ $response -gt $nb_files ]]
  then
    guess=$response
    echo "Trop haut ! Essayez encore."
  else
    guess=$response
    echo "Félicitations ! Il y a bien $nb_files fichiers."
  fi
done
