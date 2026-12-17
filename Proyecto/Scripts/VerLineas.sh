while [ -z $numero ] || ( [ ! $numero -gt 0 ] && [ ! $numero -le $(wc -l < ../Cuentas/InformacionPublica.txt ) ] ) 
do
	
	AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
	LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
	
	tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
	echo "Ingrese el numero de linea :"
	
	verti=10
	horiz=32
	tipo="numero"
	mincaracteres=1
	maxcaracteres=10
	export verti horiz tipo mincaracteres maxcaracteres 
	sh Ingreso.sh
	numero=$(cat Resultado.txt)
	
	cantLineas=$(wc -l < ../Cuentas/InformacionPublica.txt)
	
	if [ $numero -gt 0 ] && [ $numero -le $cantLineas ] 
	then
		tput cup $(($AltCentr + 11)) $(($LargCentr + 3))
		sed -n "${numero}p" ../Cuentas/InformacionPublica.txt
	else
		sh LimpiarMenu.sh
		tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
		tput setaf 1
		tput bold
		echo "numero Incorrecto"
		tput sgr0
		numero=""
	fi
done
