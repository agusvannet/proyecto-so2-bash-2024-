# proyecto-so2-bash-2024-

 Proyecto Final - Sistemas Operativos 2 (ESI - UTU, 2024)

Sistema interactivo en consola desarrollado en **Bash** como proyecto final de la asignatura Sistemas Operativos 2 en la Escuela Superior de Informática (ESI Buceo, UTU)[cite: 7].

La aplicación está pensada para que usuarios sin conocimientos de línea de comandos puedan realizar operaciones sobre el sistema operativo mediante menús en terminal[cite: 8].

## Funcionalidades

* **Gestión de cuentas y sesiones:** Registro e inicio de sesión con usuario y contraseña (`Ingreso.sh`, `InicioSesion.sh`, `Registro.sh`)[cite: 6].
* **Directorios:** Creación verificando que no exista previamente y eliminación (`CrearDirectorio.sh`, `EliminarDirectorio.sh`)[cite: 6, 9].
* **Archivos y permisos:** Creación, eliminación, listado de archivos de un directorio y visualización legible de permisos (`CrearArchivo.sh`, `EliminarArchivo.sh`, `MostrarListaDeArchivos.sh`, `MostrarPermisosArchivo.sh`)[cite: 6, 9].
* **Gestión de registros (agenda):** Búsqueda de información por campo, visualización en formato lista, lectura de líneas específicas, eliminación de registros y modificación de teléfono (`buscarInformacion.sh`, `VerContenidoFormatoLista.sh`, `VerLineas.sh`, `EliminarLinea.sh`, `ModificarTelefono.sh`)[cite: 6, 9].
* **Utilidades del sistema:** Fecha y hora en distintos formatos y calendario (`MostrarFechaDiferentesFormatos.sh`, `MostrarCalendario.sh`)[cite: 6, 9].
* **Interfaz en terminal:** Pantallas centradas y limpieza de menú (`PantallaCentrada.sh`, `LimpiarMenu.sh`)[cite: 6].

## Estructura del proyecto

```text
Proyecto/
├── Cuentas/                 # Almacenamiento de cuentas de usuario y archivos asociados
└── Scripts/
    ├── Caracteres/          # Diccionarios de caracteres para validaciones
    ├── InfoCompartida/      # Archivos auxiliares de estado entre scripts
    ├── Pantallas/           # Plantillas de texto de la interfaz en terminal
    └── *.sh                 # Scripts principales del sistema
