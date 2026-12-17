AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "Ingrese La cedula para modificar numero : "
verti=10
horiz=44
tipo="numero"
mincaracteres=8
maxcaracteres=8
export verti horiz tipo mincaracteres maxcaracteres 
sh Ingreso.sh

cedula=$(cat Resultado.txt)

if [ ! -z "$(grep -w "$cedula" ../Cuentas/InformacionPublica.txt)" ]; then
	tput cup $(($AltCentr + 12)) $(($LargCentr + 3))
	grep -w "$cedula" ../Cuentas/InformacionPublica.txt
	
	lineaModificar=$(grep -n -w "$cedula" ../Cuentas/InformacionPublica.txt | cut -d: -f1)
	
	if [ -z "$lineaModificar" ]
	then
		tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
		tput setaf 1
		tput bold
		echo "Cédula no encontrada"
		tput sgr0
	fi
else
	tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
	tput setaf 1
	tput bold
	echo "Cedula Incorrecta"
	tput sgr0
fi

tput cup $(($AltCentr + 11)) $(($LargCentr + 3))
echo "Ingrese el numero nuevo :"
verti=11
horiz=29
tipo="numero"
mincaracteres=9
maxcaracteres=9
export verti horiz tipo mincaracteres maxcaracteres
sh Ingreso.sh


numero=$(cat Resultado.txt)


lineaCedula=$(grep -w "$cedula" ../Cuentas/InformacionPublica.txt)

nombre=$(echo $lineaCedula | cut -d' ' -f2)
apellido=$(echo $lineaCedula | cut -d' ' -f3)
fecha=$(echo $lineaCedula | cut -d' ' -f5)

nuevaLinea="$cedula $nombre $apellido $numero $fecha"


sed -i "${lineaModificar}c\\$nuevaLinea" ../Cuentas/InformacionPublica.txt
