#!/bin/bash

# Exit on error
set -e

# Read your Github information securely (input will be hidden).
read -sp "Enter git email (example: your Github private email) [Default: null]: " email     && echo "" # force newline since -s doesn't print one
read -p "Enter git username (example: your Github username) [Default: null]: "    username

# Todo stub (should throw an error if null)
email=${email:-}
username=${username:-}

# Configure git
git config --global user.email "$email"
git config --global user.name  "$username"
