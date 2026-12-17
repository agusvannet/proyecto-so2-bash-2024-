clear
echo "$(grep -w $cedula ../Cuentas/InformacionPublica.txt)" > InfoCompartida/BuscaPalabra.txt

divisor=" "
numpalabra=2
export divisor numpalabra
sh DivisorPalabra.sh 
nombreUsuario=$(cat InfoCompartida/Palabra.txt)
Pantalla="Principal.txt"
export Pantalla
sh PantallaCentrada.sh
AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
tput cup $(( AltCentr + 2)) $(( $(( $LargCentr + $(( 12 - $(( ${#nombre} / 2)) )) )) )) 
echo "$nombreUsuario"
tput cup $(( AltCentr + 2)) $((LargCentr + 70))
echo "$(date +"%Y-%m-%d %H:%M")"



numero=1
tput cup $(( AltCentr + 6)) $((LargCentr + 3))
echo "1) Acciones sobre Directorios"

while [ "$opcionSeleccionada" != "0" ]
do
	if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
	then
		Pantalla="Principal.txt"
		export Pantalla
		sh PantallaCentrada.sh
		AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
		LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)	
		tput cup $(( AltCentr + 2)) $((LargCentr + 3))
		echo "$nombreUsuario"	
		tput cup $(( AltCentr + 6)) $((LargCentr + 3))	
		case $numero in 
		0)
			echo "0) Salir"
		;;
		1)
			echo "1) Acciones sobre Directorios"
		;;
		2)
			echo "2) Acciones sobre Archivos"
		;;
		3)
			echo "3) Acciones sobre archivos tipo agenda"
		;;
		4)
			echo "4) Cambiar Permisos"
		;;
		5)
			echo "5) Fecha en diferentes Formatos"
		;;
		6)
			echo "6) Calendario"
		;;
	esac
	tput cup $(( AltCentr + 2)) $((LargCentr + 70))
	echo "$(date +"%Y-%m-%d %H:%M")"

	fi

	tput civis
	read -rsn3 opcion
	tput cup $(( AltCentr + 2)) $((LargCentr + 70))
	echo "$(date +"%Y-%m-%d %H:%M")"

	
	if [[ $opcion == $'\e[A' ]]
	then
		if [ "$numero" != "6" ]
		then 
			numero=$((numero+1))
		else
			numero=0
		fi	
	
	elif [[ $opcion == $'\e[B' ]]
	then
		if [ "$numero" != "0" ]
		then 
			numero=$((numero-1))
		else
			numero=6
		fi
	elif [ -z $opcion ]
	then
		case $numero in
			0)
				tput cnorm
				opcionSeleccionada=0
			;;
			1)
				opcionSeleccionadaDir=1
				tput cup $(( AltCentr + 6)) $((LargCentr + 3))
				echo "                                                                                         "
				tput cup $(( AltCentr + 6)) $((LargCentr + 3))
				echo "1) Crear Directorio"
				numero=1
				while [ "$opcionSeleccionadaDir" != "0" ]
				do
					
					tput civis
					read -rsn3 opcion
					tput cup $(( AltCentr + 2)) $((LargCentr + 70))
					echo "$(date +"%Y-%m-%d %H:%M")"

					
					if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
					then
						Pantalla="Principal.txt"
						export Pantalla
						sh PantallaCentrada.sh
						AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
						LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)	
						tput cup $(( AltCentr + 2)) $((LargCentr + 3))
						echo "$nombreUsuario"
	
					fi
					if [[ $opcion == $'\e[A'  ]]
					then
						if [ "$numero" != "2" ]
						then
							numero=$((numero+1))
						else
							numero=0
						fi
					elif [[ $opcion == $'\e[B' ]] 
					then
						if [ "$numero" != "0" ] 
						then
							numero=$((numero-1))
						else
							numero=2
						fi
					elif [ -z $opcion ]
					then
						case $numero in 
							0)
								opcionSeleccionadaDir=0
							;;
							1)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh CrearDirectorio.sh
								opcion="a"
							;;
							2)
								tput cnorm
								export cedula
								sh LimpiarMenu.sh
								sh EliminarDirectorio.sh
								opcion="a"
							;;

						esac
					fi
					tput cup $(( AltCentr + 6)) $((LargCentr + 3))
					echo "                                                                                        "
					tput cup $(( AltCentr + 6)) $((LargCentr + 3))
					case $numero in
						0)
							echo "0) Atras"
						;;
						1)
							echo "1) Crear directorio"
						;;
						2)
							echo "2) Eliminar Directorio"
						;;
					esac	
				done
				numero=1
			;;
			2)
				opcionSeleccionadaArch=1
				tput cup $(( AltCentr + 6)) $((LargCentr + 3))
				echo "                                                                                       "
				tput cup $(( AltCentr + 6)) $((LargCentr + 3))
				echo "1) Crear Archivo"
				numero=1
				while [ "$opcionSeleccionadaArch" != "0" ]
				do
					
					tput civis
					read -rsn3 opcion
					tput cup $(( AltCentr + 2)) $((LargCentr + 70))
					echo "$(date +"%Y-%m-%d %H:%M")"

					
					if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
					then
						Pantalla="Principal.txt"
						export Pantalla
						sh PantallaCentrada.sh
						AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
						LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)	
						tput cup $(( AltCentr + 2)) $((LargCentr + 3))
						echo "$nombreUsuario"
					fi
					if [[ $opcion == $'\e[A'  ]]
					then
						if [ "$numero" != "6" ]
						then
							numero=$((numero+1))
						else
							numero=0
						fi
					elif [[ $opcion == $'\e[B' ]] 
					then
						if [ "$numero" != "0" ] 
						then
							numero=$((numero-1))
						else
							numero=6
						fi
					elif [ -z $opcion ]
					then
						case $numero in 
							0)
								opcionSeleccionadaArch=0
							;;
							1)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh CrearArchivo.sh
								opcion="a"
							;;
							2)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh EliminarArchivo.sh
								opcion="a"
							;;

							3)
								tput cnorm
								export cedula
								sh LimpiarMenu.sh
								sh CopiarArchivo.sh
								opcion="a"

							;;
							4)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh MoverArchivo.sh
								opcion="a"
							;;
							5)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh MostrarPermisosArchivo.sh
								opcion="a"
							;;
							6)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh MostrarListaDeArchivos.sh
								opcion="a"
							;;

						esac
					fi
					tput cup $(( AltCentr + 6)) $((LargCentr + 3))
					echo "                                                                                        "
					tput cup $(( AltCentr + 6)) $((LargCentr + 3))
					case $numero in
						0)
							echo "0) Atras"
						;;
						1)
							echo "1) Crear Archivo"
						;;
						2)
							echo "2) Eliminar Archivo"
						;;
						3)
							echo "3) Copiar un Archivo"
						;;
						4)
							echo "4) Mover un archivo"
						;;
						5)
							echo "5) Mostrar Permisos de un archivo"
						;;

						6)
							echo "6) Mostrar Listado de archivos"
						;;

					esac	
				done
				numero=1
			;;
			3)
				opcionSeleccionadaAgenda=1
				tput cup $(( AltCentr + 6)) $((LargCentr + 3))
				echo "                                                                                        "
				tput cup $(( AltCentr + 6)) $((LargCentr + 3))
				echo "1) Ver Contenido completo en formato listado"
				numero=1
				while [ "$opcionSeleccionadaAgenda" != "0" ]
				do
					
					tput civis
					read -rsn3 opcion
					tput cup $(( AltCentr + 2)) $((LargCentr + 70))
					echo "$(date +"%Y-%m-%d %H:%M")"

					
					if [ $(tput lines) -ne $(sed -n "1p" InfoCompartida/UltimoTamanio.txt) ] || [ $(tput cols) -ne $(sed -n "2p" InfoCompartida/UltimoTamanio.txt) ]
					then
						Pantalla="Principal.txt"
						export Pantalla
						sh PantallaCentrada.sh
						AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
						LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)	
						tput cup $(( AltCentr + 2)) $((LargCentr + 3))
						echo "$nombreUsuario"	
					fi
					if [[ $opcion == $'\e[A'  ]]
					then
						if [ "$numero" != "5" ]
						then
							numero=$((numero+1))
						else
							numero=0
						fi
					elif [[ $opcion == $'\e[B' ]] 
					then
						if [ "$numero" != "0" ] 
						then
							numero=$((numero-1))
						else
							numero=5
						fi
					elif [ -z $opcion ]
					then
						case $numero in 
							0)
								opcionSeleccionadaAgenda=0
							;;
							1)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh VerContenidoFormatoLista.sh
								opcion="a"
							;;
							2)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh VerLineas.sh
								opcion="a"
							;;

							3)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh buscarInformacion.sh
								opcion="a"

							;;
							4)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh EliminarLinea.sh
								opcion="a"
							;;
							5)
								tput cnorm
								sh LimpiarMenu.sh
								export cedula
								sh ModificarTelefono.sh
								opcion="a"
							;;
						esac
					fi
					tput cup $(( AltCentr + 6)) $((LargCentr + 3))
					echo "                                                                                        "
					tput cup $(( AltCentr + 6)) $((LargCentr + 3))
					case $numero in
							0)
								echo "0) Atras"
							;;
							1)
								echo "1) Ver Contenido completo en formato listado"
							;;
							2)
								echo "2) Ver lineas en especifico"
							;;
							3)
								echo "3) Buscar Informacion de una persona"
							;;
							4)
								echo "4) Eliminar linea de archivo segun CI Ingresada"
							;;
							5)
								echo "5) Permitir modificar el telefono de una pesona a traves de su CI"
							;;

						esac		
				done
				numero=1
			;;
			4)
				tput cnorm
				sh LimpiarMenu.sh
				export cedula
				sh ModificarPermisos.sh
				opcion="a"
				numero=1
			;;
			5)
				tput cnorm
				export cedula
				sh LimpiarMenu.sh
				sh MostrarFechaDiferentesFormatos.sh
				opcion="a"
				numero=1
			;;
			6)
				tput cnorm
				export cedula
				sh LimpiarMenu.sh
				sh MostrarCalendario.sh
				opcion="a"
				numero=1
			;;


		esac
	fi
	tput cup $(( AltCentr + 6)) $((LargCentr + 3))
	echo "                                                                                        "
	tput cup $(( AltCentr + 6)) $((LargCentr + 3))
	case $numero in 
		0)
			echo "0) Salir"
		;;
		1)
			echo "1) Acciones sobre Directorios"
		;;
		2)
			echo "2) Acciones sobre Archivos"
		;;
		3)
			echo "3) Acciones sobre archivos tipo agenda"
		;;
		4)
			echo "4) Cambiar Permisos"
		;;
		5)
			echo "5) Fecha en diferentes Formatos"
		;;
		6)
			echo "6) Calendario"
		;;
	esac
done
