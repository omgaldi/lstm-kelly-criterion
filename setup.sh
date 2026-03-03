#!/bin/bash
# Run this script from inside the lstm-kelly-criterion folder to create the GitHub repo and push.
# Requires: git, gh (GitHub CLI) — install gh from https://cli.github.com

set -e

echo "Authenticating with GitHub CLI..."
gh auth login

echo "Creating GitHub repository..."
gh repo create lstm-kelly-criterion --public --description "LSTM-Powered Kelly Criterion for Blackjack — predicts win probabilities from deck-aware sequences and sizes bets via Kelly Criterion" --source . --push

echo "Done! Your repo is live at:"
gh repo view --web
