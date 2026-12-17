AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "Ingrese el anio y mes :  0000/00"

verti=10
horiz=28
tipo="numero"
mincaracteres=4
maxcaracteres=4
export verti horiz tipo mincaracteres maxcaracteres 
sh Ingreso.sh
anio=$(cat Resultado.txt)

while [ -z "$mes" ] || [ $mes -lt 1 ] || [ $mes -gt 12 ] 
do
	verti=10
	horiz=33
	tipo="numero"
	mincaracteres=2
	maxcaracteres=2
	export verti horiz tipo mincaracteres maxcaracteres 
	sh Ingreso.sh
	mes=$(cat Resultado.txt)
	
	if [ $mes -lt 1 ] || [ $mes -gt 12 ] 
	then
		tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
		tput setaf 1
		tput bold
		echo "El mes debe estar entre 1 y 12"
		tput sgr0
		numero=""
	fi

done

echo "$(cal $mes $anio)" > InfoCompartida/archivoImprimir.txt
export verti=$(($AltCentr + 11)) horiz=$(($LargCentr + 3))
sh ImprimirArchivo.sh
