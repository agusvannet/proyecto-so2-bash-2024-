AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "Ingrese el nombre :"

verti=10
horiz=23
tipo="contrasenia"
mincaracteres=1
maxcaracteres=40
export verti horiz tipo mincaracteres maxcaracteres
sh Ingreso.sh
nombreArchivo=$(cat Resultado.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 23 + ${#nombreArchivo}))
echo "."

verti=10
horiz=$((24 + ${#nombreArchivo}))
tipo="contrasenia"
mincaracteres=1
maxcaracteres=40
export verti horiz tipo mincaracteres maxcaracteres
sh Ingreso.sh
extension=$(cat Resultado.txt)

nombreArchivo="$nombreArchivo.$extension"

resultado=$(find "../Cuentas/$cedula" -type f -name "$nombreArchivo" 2>/dev/null)

if [ ! -z "$resultado" ]
then
	rm "$resultado"
	tput cup $(($AltCentr + 11)) $(($LargCentr + 3))
	echo "Archivo Eliminado correctamente."
	tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
	echo "                                                                                        "
else
	tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
	tput setaf 1
	tput bold
	echo "Archivo inexistente"
	tput sgr0
fi
