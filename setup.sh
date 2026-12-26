#!/usr/bin/env zsh

DEV_DIR="$HOME/dev"

DOTS_DIR="$DEV_DIR/dotfiles"

DOTS=(".aliases")

function banner() {
    echo ""
    echo "***********************************"
    echo $1
    echo "***********************************"
    echo ""
}

for DOT in "${DOTFILES[@]}"
do
    ln -fsv "$DOTS_DIR/$DOT" "$HOME/$DOT"
done

banner "Boostrap completed"
