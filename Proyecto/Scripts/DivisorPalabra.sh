> InfoCompartida/Palabra.txt
texto=$(cat InfoCompartida/BuscaPalabra.txt)
contador=0
numpalabraactual=1
palabraencontrada=0
palabra=""

while [ $contador -lt ${#texto} ] && [ "$palabraencontrada" == "0" ]
do
	letra=${texto:$contador:1}
	if [ "$letra" == "$divisor" ]
	then
		if [ $numpalabraactual == $numpalabra ]
		then
			palabraencontrada=1
		fi
		numpalabraactual=$(($numpalabraactual + 1))
	elif [ $numpalabraactual == $numpalabra ]
	then
		palabra="$palabra$letra"
		if [ $contador == ${#texto} ]
		then
			palabraencontrada=1
		fi
	fi
	contador=$(($contador + 1))
done
> InfoCompartida/BuscaPalabra.txt
echo "$palabra" > InfoCompartida/Palabra.txt

