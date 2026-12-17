contador=0
while [  ${#palabra[@]} -lt $mincaracteres ] || [ ! -z $letra ]
do

	if [ "$contador" == "0" ]
	then
		vertiCentrada=$(($verti + $(sed -n 1p InfoCompartida/CordenadasCentradas.txt)))
		horizCentrada=$(($horiz + $(sed -n 2p InfoCompartida/CordenadasCentradas.txt)))
		tput cup $vertiCentrada $horizCentrada
		contador="1"
	fi
	
	read -s -n 1 letra
	tput cup $vertiCentrada $(($horizCentrada + ${#palabra[@]}))
	
	if [ ! -z $(grep -F "$letra" Caracteres/Mayusculas.txt) ] ||
	   [ ! -z $(grep -F "$letra" Caracteres/Minusculas.txt) ] ||
	   [ ! -z $(grep -F "$letra" Caracteres/Numeros.txt) ] ||
	   [ ! -z $(grep -F "$letra" Caracteres/CaracteresEspeciales.txt) ]
	then

		if [ ! ${#palabra[@]} -ge $maxcaracteres ] && [ ! -z $letra ]
		then

			if [ "$tipo" == "numero" ] 
			then
				if	[ ! -z $(grep "$letra" Caracteres/Numeros.txt) ]
				then
			
				palabra+=($letra)

				fi
			elif [ "$tipo" == "nombre" ]
			then
				if [ ! -z $(grep "$letra" Caracteres/Minusculas.txt) ] ||
                                   [ ! -z $(grep "$letra" Caracteres/Mayusculas.txt) ]
				then
			
				palabra+=($letra)

				fi
			elif [ "$tipo" == "contrasenia" ] 
			then
				if [ ! -z $(grep -F "$letra" Caracteres/Mayusculas.txt) ] ||
				   [ ! -z $(grep -F "$letra" Caracteres/Minusculas.txt) ] ||
				   [ ! -z $(grep -F "$letra" Caracteres/Numeros.txt) ] ||
				   [ ! -z $(grep -F "$letra" Caracteres/CaracteresEspeciales.txt) ]
				then

				palabra+=($letra)

				fi
			fi
	
		fi
	
	elif [ "$letra" == $'\x7f' ]
	then
	
		if [ ${#palabra[@]} -ge 1 ]
		then
			unset 'palabra[${#palabra[@]}-1]'
		fi
	
	fi
	

	espacio=""
	for ((i = 0; i < maxcaracteres; i++));
	do
		espacio+=" "
	done

	tput cup $vertiCentrada $horizCentrada
	echo "$espacio"

	tput cup $vertiCentrada $horizCentrada
	final=$(printf "%s" "${palabra[@]}")
	echo "$final"
	tput cup $vertiCentrada $((horizCentrada+${#palabra[@]}))

done

echo "$final" > Resultado.txt
