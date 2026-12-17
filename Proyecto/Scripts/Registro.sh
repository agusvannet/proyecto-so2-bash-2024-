while [ -z "$nombre" ] || [ -z "$apellido" ] || [ -z "$cedula" ] ||
      [ -z "$dia" ] || [ -z "$mes" ] || [ -z "$anio" ] ||
      [ -z "$contrasenia" ] || [ -z "$contraseniaRepeticion" ] ||
      [ -z "$numero" ] || [ "$repetir" == "si" ]
do	
	
	
	Pantalla="Registro.txt"
	export Pantalla
	sh PantallaCentrada.sh

	AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
	LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
 
	verti=5
	horiz=11
	mincaracteres=3
	maxcaracteres=12
	tipo="nombre"
	export verti horiz mincaracteres maxcaracteres tipo
	sh  Ingreso.sh
	nombre=$(cat Resultado.txt)
	
	
	
	if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
	then
		Pantalla="Registro.txt"
		export Pantalla
		sh PantallaCentrada.sh
		AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
		LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
		tput cup $((AltCentr + 5)) $((LargCentr + 11))
		echo "$nombre"

	fi
	
	verti=5
	horiz=49
	mincaracteres=3
	maxcaracteres=15
	tipo="nombre"
	export verti horiz mincaracteres maxcaracteres tipo
	sh  Ingreso.sh
	apellido=$(cat Resultado.txt)
	
	if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
	then
		Pantalla="Registro.txt"
		export Pantalla
		sh PantallaCentrada.sh
		AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
		LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
		tput cup $((AltCentr + 5)) $((LargCentr + 11))
		echo "$nombre"
		tput cup $((AltCentr + 5)) $((LargCentr + 49))
		echo "$apellido"

	fi

	verti=7
	horiz=11
	mincaracteres=8
	maxcaracteres=8
	tipo="numero"
	export verti horiz mincaracteres maxcaracteres tipo
	sh  Ingreso.sh
	cedula=$(cat Resultado.txt)
	
	if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]

	then
		Pantalla="Registro.txt"
		export Pantalla
		sh PantallaCentrada.sh
		AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
		LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
		tput cup $((AltCentr + 5)) $((LargCentr + 11))
		echo "$nombre"
		tput cup $((AltCentr + 5)) $((LargCentr + 49))
		echo "$apellido"
		tput cup $((AltCentr + 7)) $((LargCentr + 11))
		echo "$cedula"

	fi

			
	while [ !  -z "$(grep -w "$cedula" ../Cuentas/InformacionPrivada.txt)" ]
	do
		tput cup $((AltCentr + 19)) $((LargCentr + 2))
		tput setaf 1
		tput bold
		echo "La cedula ya existe"
		tput sgr0

		verti=7
		horiz=11
		mincaracteres=8
		maxcaracteres=8
		tipo="numero"
		export verti horiz mincaracteres maxcaracteres tipo
		sh  Ingreso.sh
		cedula=$(cat Resultado.txt)

		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
		fi
	

	done
	
	while [ -z "$anio" ] || [ $anio -le $(($(date +%Y) - 100)) ] || [ $anio -gt $(date +%Y) ]
	do
		verti=7
		horiz=65
		mincaracteres=4
		maxcaracteres=4
		tipo="numero"
		export verti horiz mincaracteres maxcaracteres tipo
		sh  Ingreso.sh
		anio=$(cat Resultado.txt)
		
		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
			tput cup $((AltCentr + 7)) $((LargCentr + 65))
			echo "$anio"

		fi


		if [ $anio -le $(($(date +%Y) - 100)) ] || [ $anio -gt $(date +%Y) ]
		then
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			echo "                                          "
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			tput setaf 1
			tput bold
			echo "año Incorrecto"
			tput sgr0

	
		fi
	done


	while [ -z "$mes" ] || [ $mes -le 0 ] || [ $mes -gt 12 ]
	do	
		verti=7
		horiz=70
		mincaracteres=2
		maxcaracteres=2
		tipo="numero"
		export verti horiz mincaracteres maxcaracteres tipo
		sh  Ingreso.sh
		mes=$(cat Resultado.txt)
		
		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
			tput cup $((AltCentr + 7)) $((LargCentr + 65))
			echo "$anio"
			tput cup $((AltCentr + 7)) $((LargCentr + 70))
			echo "$mes"
		fi

		if [ $mes -le 0 ] || [ $mes -gt 12 ]
		then
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			echo "                                         "
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			tput setaf 1
			tput bold
			echo "Mes Incorrecto"
			tput sgr0

		
		fi	
	done


	while [ -z "$dia" ] || [ $dia -le 0 ] || [ $dia -gt 31 ] || ( [ $mes -eq 2 ] && [ $dia -gt 29 ] )
	do
		verti=7
		horiz=73
		mincaracteres=2
		maxcaracteres=2
		tipo="numero"
		export verti horiz mincaracteres maxcaracteres tipo
		sh  Ingreso.sh
		dia=$(cat Resultado.txt)
		
		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
			tput cup $((AltCentr + 7)) $((LargCentr + 65))
			echo "$anio"
			tput cup $((AltCentr + 7)) $((LargCentr + 70))
			echo "$mes"
			tput cup $((AltCentr + 7)) $((LargCentr + 73))
			echo "$dia"
		fi

		if [ $dia -le 0 ] || [ $dia -gt 31 ] || [ $mes -eq 2 ] && [ $dia -gt 29 ]
		then
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			echo "                                         "
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			tput setaf 1
			tput bold
			echo "Dia Incorrecto"
			tput sgr0
		
		fi

	done
	
	verti=9
	horiz=22
	mincaracteres=9
	maxcaracteres=9
	tipo="numero"
	export verti horiz mincaracteres maxcaracteres tipo
	sh Ingreso.sh
	numero=$(cat Resultado.txt)
	
	if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
		Pantalla="Registro.txt"
		export Pantalla
		sh PantallaCentrada.sh
		AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
		LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
		tput cup $((AltCentr + 5)) $((LargCentr + 11))
		echo "$nombre"
		tput cup $((AltCentr + 5)) $((LargCentr + 49))
		echo "$apellido"
		tput cup $((AltCentr + 7)) $((LargCentr + 11))
		echo "$cedula"
		tput cup $((AltCentr + 7)) $((LargCentr + 65))
		echo "$anio"
		tput cup $((AltCentr + 7)) $((LargCentr + 70))
		echo "$mes"
		tput cup $((AltCentr + 7)) $((LargCentr + 73))
		echo "$dia"
		tput cup $((AltCentr + 9)) $((LargCentr + 22))
		echo "$numero"
	fi

	
	while [ "$contrasenia"  != "$contraseniaRepeticion" ] || [ -z "$contrasenia" ] || 
	      [ -z "$contraseniaRepeticion" ]
	do
		verti=11
		horiz=15
		mincaracteres=12
		maxcaracteres=30
		tipo="contrasenia"
		export verti horiz mincaracteres maxcaracteres tipo
		sh  Ingreso.sh
		contrasenia=$(cat Resultado.txt)
		
		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
			tput cup $((AltCentr + 7)) $((LargCentr + 65))
			echo "$anio"
			tput cup $((AltCentr + 7)) $((LargCentr + 70))
			echo "$mes"
			tput cup $((AltCentr + 7)) $((LargCentr + 73))
			echo "$dia"
			tput cup $((AltCentr + 9)) $((LargCentr + 22))
			echo "$numero"
			tput cup $((AltCentr + 11)) $((LargCentr + 15))
			echo "$contrasenia"
		fi

		verti=13
		horiz=23
		mincaracteres=12
		maxcaracteres=30
		tipo="contrasenia"
		export verti horiz mincaracteres maxcaracteres tipo
		sh  Ingreso.sh
		contraseniaRepeticion=$(cat Resultado.txt)
		
		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
			tput cup $((AltCentr + 7)) $((LargCentr + 65))
			echo "$anio"
			tput cup $((AltCentr + 7)) $((LargCentr + 70))
			echo "$mes"
			tput cup $((AltCentr + 7)) $((LargCentr + 73))
			echo "$dia"
			tput cup $((AltCentr + 9)) $((LargCentr + 22))
			echo "$numero"
			tput cup $((AltCentr + 11)) $((LargCentr + 15))
			echo "$contrasenia"
			tput cup $((AltCentr + 13)) $((LargCentr + 23))
			echo "$contraseniaRepeticion"
		fi

		
		if [ "$contrasenia" != "$contraseniaRepeticion" ]
		then
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			echo "                                         "
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			tput setaf 1
			tput bold
			echo "Las contrasenias deben ser iguales"
			tput sgr0
		fi
	
	done

	while [ -z "$confirmacion" ] || [ "$confirmacion" != "1" ] && [ "$confirmacion" != "2" ]
	do

		verti=15
		horiz=26
		mincaracteres=1
		maxcaracteres=1
		tipo="numero"
		export verti horiz mincaracteres maxcaracteres tipo
		sh Ingreso.sh
		confirmacion=$(cat Resultado.txt)
		
		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
			tput cup $((AltCentr + 7)) $((LargCentr + 65))
			echo "$anio"
			tput cup $((AltCentr + 7)) $((LargCentr + 70))
			echo "$mes"
			tput cup $((AltCentr + 7)) $((LargCentr + 73))
			echo "$dia"
			tput cup $((AltCentr + 9)) $((LargCentr + 22))
			echo "$numero"
			tput cup $((AltCentr + 11)) $((LargCentr + 15))
			echo "$contrasenia"
			tput cup $((AltCentr + 13)) $((LargCentr + 23))
			echo "$contraseniaRepeticion"
		fi

			
		case $confirmacion in
		1)
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			echo "                                           "
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			echo "$cedula $contrasenia" >> ../Cuentas/InformacionPrivada.txt
			echo "$cedula $nombre $apellido $numero $dia/$mes/$anio" >> ../Cuentas/InformacionPublica.txt
			mkdir ../Cuentas/$cedula
			repetir="no"
			
		;;	
	
		2)
			clear
			repetir="si"
		;;
		
		*)
			tput cup $((AltCentr + 19)) $((LargCentr + 2))
			echo "                                            "
			tput cup $((AltCentr + 19)) $((LargCentr + 2))

			tput setaf 1
			tput bold
			echo "Opcion Incorrecta"
			tput sgr0

		;;
	esac
	done
	if [ "$confirmacion" != "1" ]
	then
	while [ -z "$Salir" ] || [ "$Salir" != "1" ] && [ "$Salir" != "2" ]
	do
	
		verti=17
		horiz=22
		mincaracteres=1
		maxcaracteres=1
		tipo="numero"
		export verti horiz mincaracteres maxcaracteres tipo
		sh Ingreso.sh
		Salir=$(cat Resultado.txt)
		
		if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
		then
			Pantalla="Registro.txt"
			export Pantalla
			sh PantallaCentrada.sh
			AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
			LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
			tput cup $((AltCentr + 5)) $((LargCentr + 11))
			echo "$nombre"
			tput cup $((AltCentr + 5)) $((LargCentr + 49))
			echo "$apellido"
			tput cup $((AltCentr + 7)) $((LargCentr + 11))
			echo "$cedula"
			tput cup $((AltCentr + 7)) $((LargCentr + 65))
			echo "$anio"
			tput cup $((AltCentr + 7)) $((LargCentr + 70))
			echo "$mes"
			tput cup $((AltCentr + 7)) $((LargCentr + 73))
			echo "$dia"
			tput cup $((AltCentr + 9)) $((LargCentr + 22))
			echo "$numero"
			tput cup $((AltCentr + 11)) $((LargCentr + 15))
			echo "$contrasenia"
			tput cup $((AltCentr + 13)) $((LargCentr + 23))
			echo "$contraseniaRepeticion"
		fi

		
		case $Salir in
			1)
				repetir="no"
			;;	
		
			2)
				clear
			;;
			
			*)
				tput cup $((AltCentr + 19)) $((LargCentr + 2))
				echo "                                            "
				tput cup $((AltCentr + 19)) $((LargCentr + 2))

				tput setaf 1
				tput bold
				echo "Opcion Incorrecta"
				tput sgr0

			;;
		esac
	done
	fi

done

if [ "$confirmacion" == "1" ]
then
sh InicioSesion.sh
fi
echo "frenar" > InfoCompartida/FrenarPantallas.txt
