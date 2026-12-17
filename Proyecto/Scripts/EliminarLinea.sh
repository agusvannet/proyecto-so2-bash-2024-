 
AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "Ingrese La cedula :"
verti=10
horiz=23
tipo="numero"
mincaracteres=8
maxcaracteres=8
export verti horiz tipo mincaracteres maxcaracteres 
sh Ingreso.sh
cedula=$(cat Resultado.txt)

tput cup $(($AltCentr + 11)) $(($LargCentr + 3))
echo "Ingrese La contrasenia :"
verti=11
horiz=28
tipo="numero"
mincaracteres=12
maxcaracteres=30
export verti horiz tipo mincaracteres maxcaracteres 
sh Ingreso.sh
contrasenia=$(cat Resultado.txt)

conjunto="$cedula $contrasenia"

if [ ! -z "$(grep -w "$conjunto" ../Cuentas/InformacionPrivada.txt)" ] 
then
	lugar=$(grep -n -w "$conjunto" ../Cuentas/InformacionPrivada.txt | cut -d: -f1)
	rm -r ../Cuentas/$cedula
	sed -i "${lugar}d" ../Cuentas/InformacionPrivada.txt
	sed -i "${lugar}d" ../Cuentas/InformacionPublica.txt
else
	sh LimpiarMenu.sh
	tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
	tput setaf 1
	tput bold
	echo "Cedula y/o contrasenia Incorrecta"
	tput sgr0
	numero=""
fi
