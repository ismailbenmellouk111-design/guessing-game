#!/usr/bin/env bash

function ask_user {
    echo "Combien de fichiers se trouvent dans le repertoire actuel ?"
    echo "Entrez votre estimation :"
    read guess
}

number_of_files=$(find . -maxdepth 1 -type f | wc -l)

echo "=================================="
echo "Bienvenue dans Guessing Game"
echo "=================================="
echo "Devinez le nombre de fichiers"
echo "presents dans le repertoire actuel."

ask_user

while [[ $guess -ne $number_of_files ]]
do
    if [[ $guess -lt $number_of_files ]]
    then
        echo "Votre estimation est trop basse."
    elif [[ $guess -gt $number_of_files ]]
    then
        echo "Votre estimation est trop haute."
    fi

    echo "Veuillez essayer une nouvelle fois."
    ask_user
done

echo "Felicitations !"
echo "Votre reponse est correcte."
echo "Le repertoire contient $number_of_files fichiers."
