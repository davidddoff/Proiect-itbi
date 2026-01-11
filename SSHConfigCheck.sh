#!/bin/bash

fisier=$1

#Verificare existenta fisier
if [ ! -f "$fisier" ]; 
then
    echo "Eroare: Fisierul $fisier nu exista."
    exit 1
fi

echo "Incepe verificarea pentru: $fisier"

#verificare permisiuni
PERMS=$(stat -c "%a" "$fisier")
OWNER=$(stat -c "%U" "$fisier")

if [ "$OWNER" != "root" ]; 
then
    echo "ATENTIE: Fisierul este detinut de $OWNER (recomandat: root)."
fi

if [ "$PERMS" != "600" ];
then
    echo "ATENTIE: Permisiuni nesigure ($PERMS). Recomandat 600."
fi

#Functia de verificare setari
check_setting() {
    local param=$1
    local expected=$2
    local default=$3
    local value=$(grep -i "^$param" "$fisier" | awk '{print $2}' | tail -1)

    if [ -z "$value" ];
    then
        echo "$param: Nu este definit. Default sistem: $default."
    elif [ "$value" = "$expected" ]; then
        echo "$param: Este corect setat pe '$value'."
    else
        echo "ALERTA: $param este setat pe '$value'. Recomandat: $expected."
    fi
}

check_setting "PermitRootLogin" "no" "prohibit-password"
check_setting "PasswordAuthentication" "no" "yes"
check_setting "X11Forwarding" "no" "yes"
check_setting "MaxAuthTries" "3" "6"

#detectare duplicate
DUPES=$(grep -v '^#' "$fisier" | awk '{print $1}' | sort | uniq -d)

if [ -n "$DUPES" ]; then
    echo "ATENTIE: Urmatoarele optiuni apar de mai multe ori"
    echo "$DUPES"
else
    echo "Nu au fost gasite optiuni duplicate."
fi
