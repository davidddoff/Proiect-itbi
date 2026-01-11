#!/bin/bash

fisier=$1
  #verific existenta + permisiunile cu 4-2-1
if [ ! -f "$fisier" ];
then
    echo "Eroare: Fisierul $fisier nu exista."
    exit 1

fi

echo "Verificarea pentru $fisier"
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

#mai e de facut alea cu recomndate si duplicate
