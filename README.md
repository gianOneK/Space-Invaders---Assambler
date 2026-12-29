# MASM-Space-Invaders
El clasico juego Space Invaders, desarrollado con varias de sus funcionalidades 
originales y con otras nuevas. Esta implementacion permite jugar con varios tipos de naves 
y configurar su color en el apartado de "Diseño", como tambien una demostracion de los 
3 puntajes más altos, guardados en un archivo llamado puntajes.dat.

# Ejecucion y compilacion
El archivo principal compilable es `space.asm`. Los demas archivos ASM se incluyen desde este archivo.

El proyecto incluye `build.bat`, que:

1. Ensambla `space.asm` con `C:\MASM\MASM611\BIN\ML.EXE`.
2. Comprueba que se creo `space.obj`.
3. Enlaza `space.obj` con `LINK.EXE` dentro de DOSBox.
4. Comprueba que se creo `space.exe`.

Ejecuta `build.bat` con doble clic para compilar. Ejecuta `build.bat run` desde CMD para compilar e iniciar el juego.

No uses `MASM.EXE` dentro de DOSBox para compilar este proyecto: en la version instalada, las macros actuales producen errores durante su expansion. `ML.EXE` ensambla los fuentes actuales correctamente.

# Controles
Usa tecla ESC para regresar a atras desde dentro de los menus secundarios. 
Usa tecla ESC para salir del juego, desde el menú principal.

Menu Principal: Usa las feclas arriba-abajo para posicionar el puntero en la opcion de 
preferencia y oprime ENTER para seleccionar

Area de Juego: Usa las feclas derecha-izquierda para mover al jugador, y oprime ESPACIO
para dispara proyectil.

Menu Diseño: Usa las feclas derecha-izquierda para mover el puntero, oprime ENTER para elegir
la nave, posteriormente se te habilitará la opcion de elegir color el cual repite la misma configuracion de controles.
