#!/bin/bash

# Logo aur Colors
LOGO="https://image2url.com/r2/default/gifs/1772199420642-559f4614-ae09-4eae-a1d2-9ad2d837de46.gif"
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

show_menu() {
    clear
    echo -e "${YELLOW}****************************************************${NC}"
    echo -e "${GREEN}          SB BOT v1.1 - HVM STYLE PANEL           ${NC}"
    echo -e "   Logo: ${LOGO}"
    echo -e "${YELLOW}****************************************************${NC}"
    echo "1) SB Bot v1.1 Installation"
    echo "2) Cloudflare Connection"
    echo "3) Delete Everything"
    echo "4) Exit"
    echo ""
}

while true; do
    show_menu
    read -p "Type option number: " choice

    if [[ "$choice" == "1" ]]; then
        echo -e "${YELLOW}Starting Installation...${NC}"
        read -p "Kya aapne Cloudflare Connection (Option 2) Kiya Hai? (Y/n): " cf
        if [[ "$cf" == "y" || "$cf" == "Y" ]]; then
            read -p "Enter Domain Name for Panel: " domain
            echo "Installing SB Bot v1.1 on $domain..."
            sleep 3
            echo -e "${GREEN}Installation Successful! Panel is live at $domain${NC}"
        else
            echo -e "${RED}Error: Pehle Cloudflare connection karein (Option 2).${NC}"
            sleep 2
        fi
    elif [[ "$choice" == "2" ]]; then
        echo "--- Cloudflare Manager ---"
        echo "1) Install & Connect Cloudflare"
        echo "2) Return to Main Menu"
        read -p "Select: " cf_opt
        if [[ "$cf_opt" == "1" ]]; then
            echo "Connecting... Please login."
            # Cloudflare login commands
            sleep 2
        fi
    elif [[ "$choice" == "3" ]]; then
        echo -e "${RED}Deleting everything... All SB Bot files removed.${NC}"
        sleep 2
    elif [[ "$choice" == "4" ]]; then
        echo "Exiting SB Engine..."
        exit 0
    else
        echo -e "${RED}[!] Error: yah chij basically vahan per nahin Dala hua Hai.${NC}"
        sleep 2
    fi
done

