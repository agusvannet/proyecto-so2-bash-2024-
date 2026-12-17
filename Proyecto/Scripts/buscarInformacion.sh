AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "Ingrese La cedula a buscar :"
verti=10
horiz=32
tipo="numero"
mincaracteres=8
maxcaracteres=8
export verti horiz tipo mincaracteres maxcaracteres 
sh Ingreso.sh
numero=$(cat Resultado.txt)
	


if [ ! -z "$(grep -w $numero ../Cuentas/InformacionPublica.txt)" ] 
then
	tput cup $(($AltCentr + 11)) $(($LargCentr + 3))
	grep -w $numero ../Cuentas/InformacionPublica.txt
else
##	sh LimpiarMenu.sh
	tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
	tput setaf 1
	tput bold
	echo "Cedula Incorrecto"
	tput sgr0
	numero=""
fi
