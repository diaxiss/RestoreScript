#!/bin/bash


handle_config(){
    rm -rf ~/.config/hypr/ ~/.config/wofi ~/.config/waybar ~/.config/kitty ~/.config/swaync ~/.bashrc ~/.bash_profile
    cp -r ./hypr/ ./wofi/ ./waybar ./kitty ./swaync ~/.config/
    cp .bashrc .bash_profile ~/
}

cat pacman-pkgs.txt | cut -d ' ' -f1 | sudo pacman -S --needed -
if [ ! command -v yay > /dev/null 2>&1 ];
then
    echo "Yay is not installed!"
else
    cat aur-pkgs.txt | cut -d ' ' -f1 | yay -S --needed -
fi

echo -e "\nPackage installation complete!\n"

while true; do
    echo "============"
    echo "Config setup"
    echo "============"
    read -p 'Are you sure you want to overwrite all config files? (y/n): ' config
    case $config in
        [Yy]*)
            echo "Yes"; handle_config; break;;
        [Nn]*)
            echo "Exiting setup..."; break;;
    esac
done
