
clear

AltuTexto=$(($(wc -l < Pantallas/$Pantalla) + 1))

AltuPantalla=$(( $(tput lines) / 2))
LargPantalla=$(( $(tput cols) / 2))



largTexto=$(sed -n 1p Pantallas/$Pantalla)
largTexto=${#largTexto}

anchoImprimir=$(( $LargPantalla - $(($largTexto / 2 ))))
contador=1

while [ $(($contador - 1)) -le $AltuTexto ]
do	

	alturaImprimir=$(( $(($AltuPantalla - $(($AltuTexto / 2)))) + $contador))
	if [ $(tput cols) -ge $largTexto ] && [ $(tput lines) -ge $(wc -l < Pantallas/$Pantalla) ]
	then
		tput cup $alturaImprimir $anchoImprimir
		sed -n "${contador}p" Pantallas/$Pantalla
	else
		if [ "$contador" == "1" ]
		then
			while [ ! $(tput cols) -ge $largTexto ] && [ ! $(tput lines) -ge $(wc -l < Pantallas/$Pantalla) ]
			do
				echo "Aumente el tamaño de la pantalla para acceder al contenido"
			done
		fi
	fi
	
	if [ "$contador" == "1" ]
	then
		> InfoCompartida/CordenadasCentradas.txt
		echo "$alturaImprimir" >> InfoCompartida/CordenadasCentradas.txt 
		echo "$anchoImprimir" >> InfoCompartida/CordenadasCentradas.txt
	fi
		
	contador=$(($contador + 1))

done

echo "$(tput lines)" > InfoCompartida/UltimoTamanio.txt
echo "$(tput cols)" >> InfoCompartida/UltimoTamanio.txt
