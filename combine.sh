#!/bin/bash

GITHUB_USER="AkashLak"
FOLDER="cs11"

repos=(
  "Tea_Time_Shop"
  "Adventure_Story_Game"
  "Encryption_Decryption_Software"
  "Complex_Number_Sequence_Calculator"
  "Binary_Decimal_Hexadecimal_Convertor"
  "History_Of_Electronics_Quiz"
  "Luck_Dynasty_Digital_Betting_Game"
  "Raptors_Legacy_Tracker"
)

for repo in "${repos[@]}"; do
  echo "Adding $repo..."
  git subtree add --prefix="$FOLDER/$repo" "https://github.com/$GITHUB_USER/$repo.git" main --squash
done

echo "All done! Pushing to remote..."
git push origin main

