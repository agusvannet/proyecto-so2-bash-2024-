AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "$(date +%Y/%m/%d)"

tput cup $(($AltCentr + 12)) $(($LargCentr + 3))
echo "Hoy es $(date +%d) de $(date +%B) del anio $(date +%Y)"

tput cup $(($AltCentr + 14)) $(($LargCentr + 3))
echo "Han pasado $(date +%j) dias desde el comienzo del anio"
