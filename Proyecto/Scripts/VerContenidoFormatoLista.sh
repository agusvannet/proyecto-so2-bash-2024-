tput civis
AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
cantFilas=$(wc -l < ../Cuentas/InformacionPublica.txt)
if [ $cantFilas -le 13 ]; then
		inicio=1
		fin=$cantFilas
		echo "$(sed -n "${inicio},${fin}p" ../Cuentas/InformacionPublica.txt)" > InfoCompartida/archivoImprimir.txt
		export verti=$((AltCentr + 9)) horiz=$((LargCentr + 5))
		sh LimpiarMenu.sh
		sh ImprimirArchivo.sh
else
		tput cup $(($AltCentr + 24)) $(($LargCentr + 3))
		echo "Presiona Enter para salir del listado"
		inicio=1
		fin=13
	opcion=a
	while [ ! -z "$opcion" ]
	do
		
		echo "$(sed -n "${inicio},${fin}p" ../Cuentas/InformacionPublica.txt)" > InfoCompartida/archivoImprimir.txt
		export verti=$((AltCentr + 9)) horiz=$((LargCentr + 5))
		sh LimpiarMenu.sh
		sh ImprimirArchivo.sh
		read -rsn3 opcion
		if [[ $opcion == $'\e[A' ]]
		then
			if [ $fin -lt $cantFilas ]
			then
				fin=$((fin + 1))
				inicio=$((inicio + 1))
			fi
		elif [[ $opcion == $'\e[B' ]]
		then
			if [ $inicio -gt 1 ]
			then
				
				fin=$((fin - 1))
				inicio=$((inicio - 1))
			fi
		fi
	done	
fi
			