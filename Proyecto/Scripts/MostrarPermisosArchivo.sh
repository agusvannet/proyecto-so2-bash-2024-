AltCentr=$(sed -n "1p" InfoCompartida/CordenadasCentradas.txt)
LargCentr=$(sed -n "2p" InfoCompartida/CordenadasCentradas.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 3))
echo "Ingrese el nombre del archivo :"

directorioActual="../Cuentas/$cedula"

verti=10
horiz=35
tipo="contrasenia"
mincaracteres=1
maxcaracteres=40
export verti horiz tipo mincaracteres maxcaracteres
sh Ingreso.sh
nombreArchivo=$(cat Resultado.txt)

tput cup $(($AltCentr + 10)) $(($LargCentr + 35 + ${#nombreArchivo}))
echo "."

verti=10
horiz=$((36 + ${#nombreArchivo}))
tipo="contrasenia"
mincaracteres=1
maxcaracteres=40
export verti horiz tipo mincaracteres maxcaracteres
sh Ingreso.sh
extension=$(cat Resultado.txt)

nombreArchivo="$nombreArchivo.$extension"

if [ -e "$directorioActual/$nombreArchivo" ]; then
    permisos=$(ls -l "$directorioActual/$nombreArchivo" | awk '{print $1}')
    
    tput cup $(($AltCentr + 12)) $(($LargCentr + 3))
    echo "Permisos del archivo $nombreArchivo: $permisos"

    # Lectura de permisos
    if [[ ${permisos:1:1} == "r" ]]; then
        tput cup $(($AltCentr + 14)) $(($LargCentr + 3))
        echo "El propietario tiene permisos de lectura."
    else
        tput cup $(($AltCentr + 14)) $(($LargCentr + 3))
        echo "El propietario NO tiene permisos de lectura."
    fi

    if [[ ${permisos:2:1} == "w" ]]; then
        tput cup $(($AltCentr + 15)) $(($LargCentr + 3))
        echo "El propietario tiene permisos de escritura."
    else
        tput cup $(($AltCentr + 15)) $(($LargCentr + 3))
        echo "El propietario NO tiene permisos de escritura."
    fi

    if [[ ${permisos:3:1} == "x" ]]; then
        tput cup $(($AltCentr + 16)) $(($LargCentr + 3))
        echo "El propietario tiene permisos de ejecucion."
    else
        tput cup $(($AltCentr + 16)) $(($LargCentr + 3))
        echo "El propietario NO tiene permisos de ejecucion."
    fi

    # Permisos del grupo
    if [[ ${permisos:4:1} == "r" ]]; then
        tput cup $(($AltCentr + 17)) $(($LargCentr + 3))
        echo "El grupo tiene permisos de lectura."
    else
        tput cup $(($AltCentr + 17)) $(($LargCentr + 3))
        echo "El grupo NO tiene permisos de lectura."
    fi

    if [[ ${permisos:5:1} == "w" ]]; then
        tput cup $(($AltCentr + 18)) $(($LargCentr + 3))
        echo "El grupo tiene permisos de escritura."
    else
        tput cup $(($AltCentr + 18)) $(($LargCentr + 3))
        echo "El grupo NO tiene permisos de escritura."
    fi

    if [[ ${permisos:6:1} == "x" ]]; then
        tput cup $(($AltCentr + 19)) $(($LargCentr + 3))
        echo "El grupo tiene permisos de ejecucion."
    else
        tput cup $(($AltCentr + 19)) $(($LargCentr + 3))
        echo "El grupo NO tiene permisos de ejecucion."
    fi

    # Permisos de otros
    if [[ ${permisos:7:1} == "r" ]]; then
        tput cup $(($AltCentr + 20)) $(($LargCentr + 3))
        echo "Otros tienen permisos de lectura."
    else
        tput cup $(($AltCentr + 20)) $(($LargCentr + 3))
        echo "Otros NO tienen permisos de lectura."
    fi

    if [[ ${permisos:8:1} == "w" ]]; then
        tput cup $(($AltCentr + 21)) $(($LargCentr + 3))
        echo "Otros tienen permisos de escritura."
    else
        tput cup $(($AltCentr + 21)) $(($LargCentr + 3))
        echo "Otros NO tienen permisos de escritura."
    fi

    if [[ ${permisos:9:1} == "x" ]]; then
        tput cup $(($AltCentr + 22)) $(($LargCentr + 3))
        echo "Otros tienen permisos de ejecucion."
    else
        tput cup $(($AltCentr + 22)) $(($LargCentr + 3))
        echo "Otros NO tienen permisos de ejecucion."
    fi
else
   tput cup $(($AltCentr + 27)) $(($LargCentr + 3))
tput setaf 1
tput bold
echo "El archivo no existe."
tput sgr0
    
fi
