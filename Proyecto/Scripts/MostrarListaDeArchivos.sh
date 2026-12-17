AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)

tput cup $((AltCentr + 10)) $(( LargCentr + 3))
echo "Opcion en Construccion..."