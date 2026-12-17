carpeta=$(ls -1 -d ../Cuentas/$cedula/*/ 2>/dev/null)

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
nombreDirectorio=$(cat Resultado.txt)
resultado=$(find ../Cuentas/$cedula  -type d | grep /$nombreDirectorio | sed -n 1p | rev | cut -d'/' -f1 | rev)
direccion=$(find ../Cuentas/$cedula  -type d | grep /$nombreDirectorio | sed -n 1p)
	
if [ "$resultado" == "$nombreDirectorio" ] && [ "$direccion" != "../Cuentas/$cedula" ]
then
	rm -rf "$direccion"
	tput cup $(($AltCentr + 11)) $(($LargCentr + 3))
	echo "Directorio Eliminado correctamente."
	tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
	echo "                                                                                        "
else	
	tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
	tput setaf 1
	tput bold
	echo "Directorio inexistente"
	tput sgr0
fi