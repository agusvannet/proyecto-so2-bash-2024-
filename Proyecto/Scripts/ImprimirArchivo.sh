cantFilas=$(wc -l < InfoCompartida/archivoImprimir.txt)
contador=1
while [ $contador -le $cantFilas ]  
do
	tput cup $(($verti + $contador)) $horiz
	sed -n "${contador}p" InfoCompartida/archivoImprimir.txt
	contador=$(($contador + 1))
done
