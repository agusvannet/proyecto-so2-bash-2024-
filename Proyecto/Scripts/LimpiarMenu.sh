AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
	
	tput cup $(($AltCentr + 10)) $(($LargCentr + 3))

contador=0
while [ $contador -lt 16 ]
do
tput cup $(($AltCentr + $(($contador + 9 )) )) $(($LargCentr + 1))
echo "                                                                                            "
contador=$(($contador + 1))
done