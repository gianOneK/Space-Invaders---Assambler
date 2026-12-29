; __________________________________
; JUEGO DE SPACE INVADERS - MASM
; __________________________________
; CONTROLES:
; Flechas: Mover el jugador
; ESPACIO: Disparar
; ESC: Salir
; __________________________________
;
.MODEL SMALL
INCLUDE colisi.asm
INCLUDE nums.asm
INCLUDE menu.asm
INCLUDE barri.asm
INCLUDE alien.asm
INCLUDE nave.asm
INCLUDE persis.asm



.DATA

    ; Archivo con historial de puntajes
PLAYER_STATE STRUC
    jugador_x dw 150
    jugador_y dw 140
    jugador_size dw 20
    jugador_vivo dw 1
    jugador_vidas dw 3
PLAYER_STATE ENDS

BALA_STATE STRUC
    bala_x dw 0
    bala_y dw 0
    bala_activa dw 0
    bala_y_anterior dw 0
BALA_STATE ENDS

LEVEL_STATE STRUC
    nivel_actual dw 1
    delay_max_nivel dw 110
    delay_max dw 110
    contador_delay_global dw 0
    delay_disparo dw 250
    contador_disparo dw 0
    semilla_random dw 1234
    direccion_fila dw 1
    cont_vivos_aliens dw 36
LEVEL_STATE ENDS

SCORE_STATE STRUC
    top_puntaje_1 dw 0
    top_puntaje_2 dw 0
    top_puntaje_3 dw 0
    puntaje_total dw 0
    puntaje_global dw 0
    cangrejos_puntaje_base dw 10
    pulpos_puntaje_base dw 20
    calamares_puntaje_base dw 30
    digito_1 db 0
    digito_2 db 0
    digito_3 db 0
    digito_4 db 0
    digito_5 db 0
    error_persistencia db 0
SCORE_STATE ENDS

MENU_STATE STRUC
    opcion_menu dw 0
    opcion_seleccionada db 0
MENU_STATE ENDS

DESIGN_STATE STRUC
    opcion_nave dw 1
    color_nave db 15
DESIGN_STATE ENDS

BARRICADE_STATE STRUC
    barricadas_dibu dw 0
    barricada1_x1 dw 60
    barricada1_x2 dw 90
    barricada1_y1 dw 145
    barricada1_y2 dw 160
    barricada2_x1 dw 145
    barricada2_x2 dw 175
    barricada2_y1 dw 145
    barricada2_y2 dw 160
    barricada3_x1 dw 230
    barricada3_x2 dw 260
    barricada3_y1 dw 145
    barricada3_y2 dw 160
    quien_colisono_barricada db 0
BARRICADE_STATE ENDS

    archivo_puntajes db "puntajes.dat", 0
    error_persistencia_msg db "Error al acceder a puntajes.dat. Presione una tecla...", "$"

    score SCORE_STATE <>





    aux_alien_x dw ?
    aux_alien_y dw ?


    alien_x dw 36 dup(?)
    alien_y dw 36 dup(?)
    alien_vivo dw 36 dup(?)























































































































    barricades BARRICADE_STATE <>















    player PLAYER_STATE <>






    design DESIGN_STATE <>



    bala BALA_STATE <>





    bala_alien BALA_STATE <>





    level LEVEL_STATE <>










    menu MENU_STATE <>


.CODE
.STARTUP

principal PROC
    call cargar_top_3_archivo
   ; Mostrar menú principal usando la macro
    MENU_PRINCIPAL menu.opcion_menu

    ; AX contiene la opción seleccionada
    mov menu.opcion_menu, ax

    cmp menu.opcion_menu, 1
    je iniciar_juego

    cmp menu.opcion_menu, 2
    je mostras_diseno

    cmp menu.opcion_menu, 3
    je mostrar_ranking

    jmp salir_juego


iniciar_juego:
    ; Establecer modo gráfico 13h (320x200 píxeles, 256 colores)
    mov ax, 0013h
    int 10h

    mov level.nivel_actual, 1
    call reinicializar_juego

bucle_juego:
    ; ___ ACTUALIZAR ALIENS ___
    call control_puntaje
    call actualizar_todos_aliens

    ; ___ ACTUALIZAR DISPARO ___
    call actualizar_bala

    ;___BARRICADAS___

    call barricadas

     ; ___ ACTUALIZAR DISPARO DE ALIENS ___
    call generar_disparo_alien
    call actualizar_bala_alien

    ; ___ VERIFICAR COLISIÓN BALA ALIEN CON JUGADOR ___
    call verificar_colision_jugador
    cmp player.jugador_vivo, 0
    je verificar_vidas

    ; ___ VERIFICAR COLISIONES ___
    call verificar_colisiones

    ; ___ VERIFICAR COLISIÓN ALIENS CON JUGADOR ___
    call verificar_colision_aliens_jugador

    ;  VERIFICAR SI NIVEL COMPLETADO
    cmp level.cont_vivos_aliens, 0
    je pasar_nivel


    ; ___ DIBUJAR ALIENS VIVOS ___
    call dibujar_todos_aliens

       ; DIBUJAR NÚMERO DE NIVEL
    call dibujar_nivel

    ; ___ DIBUJAR BALA DE ALIEN SI ESTÁ ACTIVA ___
    cmp bala_alien.bala_activa, 1
    jne salta_dibujar_bala_alien
    call dibujar_bala_alien
salta_dibujar_bala_alien:

    ;___ DIBUJAR BALA DEL JUGADOR SI ESTÁ ACTIVA ___
    cmp bala.bala_activa, 1
    jne salta_dibujar_bala_jugador
    call dibujar_bala
salta_dibujar_bala_jugador:

    ; ___ DIBUJAR JUGADOR ___
    call dibujar_jugador

    ; ___ DELAY (CONTROL DE VELOCIDAD) ___
    call esperar

    ; ___ DETECTAR ENTRADA DEL TECLADO ___
    mov ah, 01h
    int 16h
    jz bucle_juego

    ; BOTON ESC
    mov ah, 00h
    int 16h
    cmp al, 27
    je volver_menu

    cmp ah, 48h
    ;je mover_arriba
    cmp ah, 50h
    ;je mover_abajo
    cmp ah, 4Bh
    je mover_izquierda
    cmp ah, 4Dh
    je mover_derecha

    cmp al, 20h
    je disparar

    jmp bucle_juego  ; REINICIO DEL BUCLE DEL JUEGO

verificar_vidas:
    call control_vidas_pantalla
    cmp player.jugador_vidas, 0
    je mostrar_game_over
    jmp reiniciar_juego

pasar_nivel:
    cmp level.nivel_actual, 10
    je volver_menu
    call control_niveles
    jmp bucle_juego

mostrar_game_over:
    mov ax, 0003h
    int 10h

    mov ax, 0013h
    int 10h

    mov ax, score.puntaje_total
    mov score.puntaje_global, ax
    call actualizar_top_3
    call MENU_GAMEOVER          ; Mostrar menú y esperar selección

    ; Verificar qué opción eligió
    cmp menu.opcion_seleccionada, 0
    je reiniciar_juego          ; Reintentar (volver al juego)

    cmp menu.opcion_seleccionada, 1
    je volver_menu_sin_guardar  ; Ya se guardó al entrar al Game Over

    cmp menu.opcion_seleccionada, 2
    je salir_juego              ; Salir

    jmp volver_menu_sin_guardar

reiniciar_juego:
    mov ax, 0003h               ; Limpiar pantalla
    int 10h

    mov ax, 0013h               ; Volver a modo gráfico
    int 10h

    call reinicializar_juego

    jmp bucle_juego

; ___ MOVIMIENTO DEL JUGADOR ___

mover_izquierda:
    call limpiar_jugador
    cmp player.jugador_x, 10
    jle bucle_juego
    sub player.jugador_x, 2
    jmp bucle_juego

mover_derecha:
    call limpiar_jugador
    mov ax, player.jugador_x
    add ax, 15
    cmp ax, 310
    jge bucle_juego
    add player.jugador_x, 2
    jmp bucle_juego

; ___ DISPARO ___

disparar:
    cmp bala.bala_activa, 1
    je bucle_juego

    mov ax, player.jugador_x
    add ax, 5
    mov bala.bala_x, ax

    mov ax, player.jugador_y
    mov bala.bala_y, ax
    mov bala.bala_y_anterior, ax

    mov bala.bala_activa, 1
    jmp bucle_juego

;OPCIONES DE MENU PRINCIPAL
mostras_diseno:
    mov ax, 0003h
    int 10h
    mov ax, 0013h
    int 10h
    MENU_DISENO
    jmp principal



mostrar_ranking:
     mov ax, 0003h
    int 10h
    mov ax, 0013h
    int 10h
    call mostrar_top_3
      mov ah, 00h
    int 16h
    jmp principal

volver_menu:
    mov ax, score.puntaje_total
    call actualizar_top_3

volver_menu_sin_guardar:
    mov score.puntaje_total,0
    mov score.puntaje_global,0
    mov ax, 0003h               ; Limpiar pantalla
    int 10h
    jmp principal

; ___ SALIR DEL JUEGO ___

salir_juego:
    mov ax, 0003h
    int 10h

    mov ah, 4Ch
    int 21h
principal ENDP



control_niveles PROC
    inc level.nivel_actual
    sub level.delay_max_nivel, 8
    sub level.delay_disparo, 15
    call dibujar_nivel
    call reinicializar_juego
    ret
control_niveles ENDP


dibujar_nivel PROC NEAR
    mov ax, level.nivel_actual
    DIGITOS_PUNTAJES ax
    DIBUJAR_N_PE 146, 8, 15, 1
    DIBUJAR_I_PE 151, 8, 15, 1
    DIBUJAR_V_PE 155, 8, 15, 1
    DIBUJAR_E_PE 160, 8, 15, 1
    DIBUJAR_L 165, 8, 15, 1
    DIBUJA_DIGITO score.digito_5, (174), (7)
    ret
dibujar_nivel ENDP







control_vidas_pantalla PROC

    mov ax, player.jugador_vidas
    DIGITOS_PUNTAJES ax
    DIBUJA_DIGITO score.digito_5, 295, 9
    DIBUJAR_CORAZON 280, 8, 4, 2
    ret
control_vidas_pantalla ENDP

; _______________________________
; PROCEDIMIENTOS DE LA BALA (DISPARO)
; _______________________________

actualizar_bala PROC
    cmp bala.bala_activa, 0
    je salida_bala

    mov ax, bala.bala_y
    mov bala.bala_y_anterior, ax

    sub bala.bala_y, 2

    cmp bala.bala_y, 18 ; LIMITE SUPERIOS BALA JUGADOR
    jge salida_bala

    mov bala.bala_activa, 0

salida_bala:
    call limpiar_bala
    ret
actualizar_bala ENDP

dibujar_bala PROC
    push ax
    push cx
    push dx

    call limpiar_bala

    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0

    mov cx, bala.bala_x
    mov dx, bala.bala_y
    int 10h

    mov cx, bala.bala_x
    mov dx, bala.bala_y
    add dx, 1
    int 10h

    pop dx
    pop cx
    pop ax
    ret
dibujar_bala ENDP

limpiar_bala PROC
    push ax
    push cx
    push dx

    mov ah, 0Ch
    mov al, 00h
    mov bh, 0

    mov cx, bala.bala_x
    mov dx, bala.bala_y_anterior
    int 10h

    mov cx, bala.bala_x
    mov dx, bala.bala_y_anterior
    add dx, 1
    int 10h

    pop dx
    pop cx
    pop ax
    ret
limpiar_bala ENDP


; _________________________________
; PROCEDIMIENTOS DE DISPARO DE ALIENS
; ________________________________

actualizar_bala_alien PROC
    cmp bala_alien.bala_activa, 0
    je salida_bala_alien

    mov ax, bala_alien.bala_y
    mov bala_alien.bala_y_anterior, ax

    add bala_alien.bala_y, 1          ; Los aliens disparan hacia abajo

    cmp bala_alien.bala_y, 200        ; Si llega al fondo
    jl salida_bala_alien

    mov bala_alien.bala_activa, 0

salida_bala_alien:
    call limpiar_bala_alien
    ret
actualizar_bala_alien ENDP

dibujar_bala_alien PROC
    push ax
    push cx
    push dx

    call limpiar_bala_alien

    mov ah, 0Ch
    mov al, 0Ch              ; Color rojo para disparos aliens
    mov bh, 0

    mov cx, bala_alien.bala_x
    mov dx, bala_alien.bala_y
    int 10h

    mov cx, bala_alien.bala_x
    mov dx, bala_alien.bala_y
    add dx, 1
    int 10h

    pop dx
    pop cx
    pop ax
    ret
dibujar_bala_alien ENDP

limpiar_bala_alien PROC
    push ax
    push cx
    push dx

    mov ah, 0Ch
    mov al, 00h
    mov bh, 0

    mov cx, bala_alien.bala_x
    mov dx, bala_alien.bala_y_anterior
    int 10h

    mov cx, bala_alien.bala_x
    mov dx, bala_alien.bala_y_anterior
    add dx, 1
    int 10h

    pop dx
    pop cx
    pop ax
    ret
limpiar_bala_alien ENDP

; _______________________________
; GENERAR DISPARO ALEATORIO DE ALIEN
; _______________________________

generar_disparo_alien PROC
    push ax
    push bx
    push dx

    ; Verificar si ya hay una bala activa
    cmp bala_alien.bala_activa, 1
    je fin_generar_disparo

    ; Incrementar contador de disparo
    inc level.contador_disparo
    mov ax, level.contador_disparo
    cmp ax, level.delay_disparo
    jl fin_generar_disparo

    ; Reiniciar contador
    mov level.contador_disparo, 0

    ; Generar número aleatorio (0-35 para 36 aliens)
    call obtener_random
    mov bx, ax
    and bx, 63               ; Limitar a 0-63 antes de rechazar 36-63
    cmp bx, 35
    jg fin_generar_disparo

    ; Buscar el alien correspondiente y disparar si está vivo
    call seleccionar_alien_disparador

fin_generar_disparo:
    pop dx
    pop bx
    pop ax
    ret
generar_disparo_alien ENDP

; _______________________________
; OBTENER NÚMERO ALEATORIO
; _______________________________

; Entrada none; salida AX=random; preserva BX/CX/DX
obtener_random PROC
    push bx
    push cx
    push dx

    ; Leer el timer del sistema (genera valores pseudo-aleatorios)
    mov ah, 00h
    int 1Ah              ; Devuelve CX:DX = contador de ticks

    ; Combinar con la semilla anterior
    mov ax, dx
    add ax, level.semilla_random
    mov bx, 25173        ; Constante prima
    mul bx
    add ax, 13849        ; Otra constante

    mov level.semilla_random, ax

    pop dx
    pop cx
    pop bx
    ret
obtener_random ENDP

; ________________________________________
; SELECCIONAR ALIEN PARA DISPARAR
; ________________________________________

; Entrada BX=index0-35; salida bala_alien; preserva AX/BX/CX/SI
seleccionar_alien_disparador PROC
    push ax
    push bx
    push cx
    push si

    cmp bx, 35
    jg fin_seleccionar_alien

    mov si, bx
    shl si, 1
    cmp alien_vivo[si], 1
    jne fin_seleccionar_alien

    mov ax, alien_x[si]
    add ax, 5
    mov bala_alien.bala_x, ax
    mov ax, alien_y[si]
    add ax, 8
    mov bala_alien.bala_y, ax
    mov bala_alien.bala_y_anterior, ax
    mov bala_alien.bala_activa, 1

fin_seleccionar_alien:
    pop si
    pop cx
    pop bx
    pop ax
    ret
seleccionar_alien_disparador ENDP


; _________________________________________
; VERIFICAR COLISIÓN BALA ALIEN CON JUGADOR
; _________________________________________
verificar_colision_jugador PROC
    push ax
    push bx

    cmp bala_alien.bala_activa, 0
    je no_colision_jugador

    ; Verificar X
    mov ax, bala_alien.bala_x
    mov bx, player.jugador_x
    cmp ax, bx
    jl no_colision_jugador

    mov ax, bala_alien.bala_x
    mov bx, player.jugador_x
    add bx, 15
    cmp ax, bx
    jg no_colision_jugador

    ; Verificar Y
    mov ax, bala_alien.bala_y
    mov bx, player.jugador_y
    cmp ax, bx
    jl no_colision_jugador

    mov ax, bala_alien.bala_y
    mov bx, player.jugador_y
    add bx, 18
    cmp ax, bx
    jg no_colision_jugador

    mov player.jugador_vivo, 0
    dec player.jugador_vidas
    mov bala_alien.bala_activa, 0
    call control_vidas_pantalla
    jmp no_colision_jugador


no_colision_jugador:
    pop bx
    pop ax
    ret
verificar_colision_jugador ENDP



; ___ REINICIALIZAR VARIABLES ___

; Entrada none; salida estado inicial; preserva AX/BX/CX/DX/BP/DI
reinicializar_juego PROC
    push ax
    push bx
    push cx
    push dx
    push bp
    push di

    mov player.jugador_x, 150
    mov player.jugador_y, 170
    mov player.jugador_vivo, 1

    mov bala.bala_activa, 0
    mov bala_alien.bala_activa, 0

    mov bp, 0
reiniciar_alien_loop:
    cmp bp, 36
    jge reiniciar_alien_done

    mov di, bp
    shl di, 1

    mov ax, bp
    mov dx, 0
    mov bx, 9
    div bx
    mov cx, dx
    mov ax, dx
    mov bx, 20
    mul bx
    add ax, 15
    mov alien_x[di], ax

    mov ax, bp
    mov dx, 0
    mov bx, 9
    div bx
    mov bx, 15
    mul bx
    add ax, 20
    mov alien_y[di], ax
    mov alien_vivo[di], 1

    inc bp
    jmp reiniciar_alien_loop

reiniciar_alien_done:
    mov level.cont_vivos_aliens, 36
    mov level.contador_delay_global, 0
    mov level.contador_disparo, 0
    mov level.direccion_fila, 1
    mov barricades.barricadas_dibu, 0

    mov ax, level.delay_max_nivel
    mov level.delay_max, ax
    xor ax, ax
    call control_vidas_pantalla

    pop di
    pop bp
    pop dx
    pop cx
    pop bx
    pop ax
    ret
reinicializar_juego ENDP


control_puntaje PROC
    mov ax, score.puntaje_total
    DIGITOS_PUNTAJES ax
    DIBUJAR_PUNTAJE score.digito_1, score.digito_2, score.digito_3, score.digito_4, score.digito_5, 20, 9
    ret
control_puntaje ENDP


; ________________________________________
; PROCEDIMIENTO DE DELAY (CONTROL DE VELOCIDAD)
; ________________________________________

esperar PROC
    push cx

    mov cx, 5000h
bucle_espera:
    loop bucle_espera

    pop cx
    ret
esperar ENDP




END principal