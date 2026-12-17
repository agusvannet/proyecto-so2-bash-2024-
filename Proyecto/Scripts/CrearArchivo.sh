
carpeta=$(ls -1 -d ../Cuentas/$cedula/*/ 2>/dev/null)

AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)
tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "Ingrese el nombre :"
directorioActual="../Cuentas/$cedula"

verti=10
horiz=23
tipo="contrasenia"
mincaracteres=1
maxcaracteres=40
export verti horiz tipo mincaracteres maxcaracteres 
sh Ingreso.sh
nombreArchivo=$(cat Resultado.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + ((23 + ${#nombreArchivo}))))
echo "."

verti=10
horiz=$((24 + ${#nombreArchivo}))
tipo="contrasenia"
mincaracteres=1
maxcaracteres=40
export verti horiz tipo mincaracteres maxcaracteres 
sh Ingreso.sh
nombreArchivo="$nombreArchivo.$(cat Resultado.txt)"

tput cup $(($AltCentr + 11)) $(($LargCentr + 3))
echo "Ingrese el tipo (txt,jar,etc) :"



if [ ! -z "$carpeta" ]
then
	if [ ! -f "$directorioActual/$nombreArchivo" ]
	then
		tput cup $((AltCentr + 11)) $((LargCentr + 3))
		echo "Deseas crearlo en un sub directorio o en el actual? (1-actual,2-sub) :"
		export verti=11 horiz=74 mincaracteres=1 maxcaracteres=1 tipo="numero"
		sh Ingreso.sh
		opcion=$(cat Resultado.txt)
		case $opcion in
			1)
				touch "../Cuentas/$cedula/$nombreArchivo"
				tput cup $((AltCentr + 12)) $((LargCentr + 3))
				echo "Archivo Creado"
			;;
			2)
				ArchivoCreadoOerror=""
				while [ -z "$ArchivoCreadoOerror" ]
				do
					tput cup $((AltCentr + 12)) $((LargCentr + 3))
					Lista=$(find "$directorioActual" -mindepth 1 -maxdepth 1 -type d | sed 's|^.*/||' | xargs)
					if [ ! -z "$Lista" ]
					then
						if [ "$directorioActual" == "../Cuentas/$cedula" ]
						then
							echo "$Lista" | fold -w 80 > InfoCompartida/archivoImprimir.txt
							tput setaf 4
							tput bold
							export verti=$((AltCentr + 11)) horiz=$((LargCentr + 3))
							sh ImprimirArchivo.sh
							tput sgr0
							tput cup $((AltCentr +$(( $(wc -l < InfoCompartida/archivoImprimir.txt)  + 12 )))) $((LargCentr + 3))
							echo "En que directorio deseas crearlo? : "
							export verti=$(( $(wc -l < InfoCompartida/archivoImprimir.txt)  + 12 )) horiz=39 mincaracteres=1 maxcaracteres=40 tipo=contrasenia
							sh Ingreso.sh
							Respuesta=$(cat Resultado.txt)
							if [ ! -z  "$(echo "$Lista" | grep -w "$Respuesta" )" ]
							then
								directorioActual="$directorioActual/$Respuesta"
							else
								tput setaf 1
								tput bold
								tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
								echo "Archivo inexistente"
								tput sgr0
								ArchivoCreadoOerror="uh"
							fi
							sh LimpiarMenu.sh
						else
							tput cup $((AltCentr + 11)) $((LargCentr + 3))
							echo "Deseas crearlo en un sub directorio o en el actual? (1-actual,2-sub) :"
							export verti=11 horiz=74 mincaracteres=1 maxcaracteres=1 tipo="numero"
							sh Ingreso.sh
							subOpcion=$(cat Resultado.txt)
							case $subOpcion in
								1)
									touch "$directorioActual/$nombreArchivo "
									tput cup $((AltCentr + 10)) $((LargCentr + 3))
									echo "Archivo Creado en $directorioActual"
									ArchivoCreadoOerror="uh"
								;;
								2)
									echo "$Lista" | fold -w 80 > InfoCompartida/archivoImprimir.txt
									tput setaf 4
									tput bold
									export verti=$((AltCentr + 11)) horiz=$((LargCentr + 3))
									sh ImprimirArchivo.sh
									tput sgr0
									tput cup $((AltCentr +$(( $(wc -l < InfoCompartida/archivoImprimir.txt)  + 12 )))) $((LargCentr + 3))
									echo "En que directorio deseas crearlo? : "
									export verti=$(( $(wc -l < InfoCompartida/archivoImprimir.txt)  + 12 )) horiz=39 mincaracteres=1 maxcaracteres=40 tipo=contrasenia
									sh Ingreso.sh
									Respuesta=$(cat Resultado.txt)
									if [ ! -z  "$(echo "$Lista" | grep -w "$Respuesta" )" ]
									then
										directorioActual="$directorioActual/$Respuesta"
									else
										tput setaf 1
										tput bold
										tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
										echo "Directorio inexistente"
										tput sgr0
										ArchivoCreadoOerror="uh"
									fi
									sh LimpiarMenu.sh
								;;
							esac
						fi
					else
						touch "$directorioActual/$nombreArchivo"
						tput cup $((AltCentr + 10)) $((LargCentr + 3))
						echo "Archivo Creado en $directorioActual"
						ArchivoCreadoOerror="uh"
					fi
				done
			;;
			*)
				tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
				tput setaf 1
				tput bold
				echo "opcion inexistente"
				tput sgr0
				sh LimpiarMenu.sh
				ArchivoCreadoOerror="uh"
			;;
		esac
	else
		tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
		tput setaf 1
		tput bold
		echo "Archivo existente"
		tput sgr0
		sh LimpiarMenu.sh
	fi
else
	touch "../Cuentas/$cedula/$nombreArchivo "
	tput cup $((AltCentr + 11)) $((LargCentr + 3))
	echo "Archivo Creado"

fi