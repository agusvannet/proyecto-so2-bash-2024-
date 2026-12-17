salir=""
registro=""
while [ "$salir" != "1" ]
do
	cedula=""
	contrasenia=""
	registro=""
	salir=""
	
	Pantalla="InicioSesion.txt"
	export Pantalla
	sh PantallaCentrada.sh
	AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
	LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
	
	
	verti=6
	horiz=13
	mincaracteres=8
	maxcaracteres=8
	tipo="numero"
	export verti horiz mincaracteres maxcaracteres tipo
	sh Ingreso.sh
	cedula=$(cat Resultado.txt)
	
	if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
	then
		Pantalla="InicioSesion.txt"
		export Pantalla
		sh PantallaCentrada.sh
		AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
		LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
		tput cup $((AltCentr + 6)) $((LargCentr + 13))
		echo "$cedula"
	fi
	
	
	verti=10
	horiz=17
	mincaracteres=12
	maxcaracteres=30
	tipo="contrasenia"
	export verti horiz mincaracteres maxcaracteres tipo
	sh Ingreso.sh
	contrasenia=$(cat Resultado.txt)
	
	if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
	then
		Pantalla="InicioSesion.txt"
		export Pantalla
		sh PantallaCentrada.sh
		AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
		LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
		tput cup $((AltCentr + 6)) $((LargCentr + 13))
		echo "$cedula"
		tput cup $((AltCentr + 10)) $((LargCentr + 17))
		echo "$contrasenia"
	fi
	
	
	cedulaConfirmacion=$(grep -w "$cedula" ../Cuentas/InformacionPrivada.txt)
	contraseniaConfirmacion=$(grep -w "$contrasenia" ../Cuentas/InformacionPrivada.txt)
	existencia=$(grep -w "$cedula" ../Cuentas/InformacionPrivada.txt)
	
	if [ ! -z "$existencia" ] &&
	   [ "$contraseniaConfirmacion" == "$cedulaConfirmacion" ]
	then
	
		export cedula
		sh Principal.sh
	
	else
		tput cup $((AltCentr + 22)) $((LargCentr + 4))
		tput setaf 1
		tput bold
		echo "Usuario Y/O contrasenia erroneos"
		tput sgr0

	
		while [ -z "$registro" ] || [ "$registro" != "1" ] && [ "$registro" != "2" ] 
		do
		
			verti=14
			horiz=31
			mincaracteres=1
			maxcaracteres=1
			tipo="numero"
			export verti horiz mincaracteres maxcaracteres tipo
			sh Ingreso.sh
			registro=$(cat Resultado.txt)
		
		
			if [ -z "$registro" ] || [ "$registro" != "1" ] && [ "$registro" != "2" ]
			then
				tput cup $((AltCentr + 22)) $((LargCentr + 4))
				echo "                                 "
				tput cup $((AltCentr + 22)) $((LargCentr + 4))
				tput setaf 1
				tput bold
				echo "Opcion Ingresada Invalida"
				tput sgr0
	
				registro=""
			fi
			if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
			then
				Pantalla="InicioSesion.txt"
				export Pantalla
				sh PantallaCentrada.sh
				AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
				LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
				tput cup $((AltCentr + 6)) $((LargCentr + 13))
				echo "$cedula"
				tput cup $((AltCentr + 10)) $((LargCentr + 17))
			echo "$contrasenia"
			tput cup $((AltCentr + 14)) $((LargCentr + 31))
			echo "$registro"
		
			fi
			if [ "$registro" == "1" ]
			then
				sh Registro.sh
			fi
			if [ "$registro" == "2" ]
			then
				while [ -z "$salir" ] || [ "$salir" != "2" ] && [ "$salir" != "1" ] 
				do 
					verti=18
					horiz=24
					mincaracteres=1
					maxcaracteres=1
					tipo="numero"
					export verti horiz mincaracteres maxcaracteres tipo
					sh Ingreso.sh
					salir="$(cat Resultado.txt)"
					
					
					if [ -z "$salir" ] || [ "$salir" != "1" ] && [ "$salir" != "2" ]
					then 
						tput cup $((AltCentr + 22)) $((LargCentr + 4))
						echo "                                 "
						tput cup $((AltCentr + 22)) $((LargCentr + 4))
						tput setaf 1
						tput bold
						echo "Opcion Ingresada Invalida"
						tput sgr0
	 
						salir=""
					fi
					if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
					then
						Pantalla="InicioSesion.txt"
						export Pantalla
						sh PantallaCentrada.sh
						AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
						LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
						tput cup $((AltCentr + 6)) $((LargCentr + 13))
						echo "$cedula"
						tput cup $((AltCentr + 10)) $((LargCentr + 17))
						echo "$contrasenia"
						tput cup $((AltCentr + 14)) $((LargCentr + 31))
						echo "$registro"
						tput cup $((AltCentr + 18)) $((LargCentr + 24))
						echo "$salir"
				
					fi
				done
			fi
		done
	fi
done	