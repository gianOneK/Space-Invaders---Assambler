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
    archivo_puntajes db "puntajes.dat", 0
    error_persistencia_msg db "Error al acceder a puntajes.dat. Presione una tecla...", "$"
    
    ; Guardar los 3 mejores puntajes en memoria
    top_puntaje_1 dw 0
    top_puntaje_2 dw 0
    top_puntaje_3 dw 0
    error_persistencia db 0
    
    ;AUXILIARES PARA LLAMAR MACROS
    aux_alien_x dw ?
    aux_alien_y dw ?
    aux_alien_vivo dw ?
    aux_puntajebase_alien dw ?


    ;___FILA 1 DE ALIENS (Y =20) ___
    alien1_1_x      dw 15   
    alien1_1_y      dw 20
    alien1_1_vivo   dw 1
    
    alien1_2_x      dw 35
    alien1_2_y      dw 20
    alien1_2_vivo   dw 1
    
    alien1_3_x      dw 55
    alien1_3_y      dw 20
    alien1_3_vivo   dw 1
    
    alien1_4_x      dw 75
    alien1_4_y      dw 20
    alien1_4_vivo   dw 1
    
    alien1_5_x      dw 95
    alien1_5_y      dw 20
    alien1_5_vivo   dw 1
    
    alien1_6_x      dw 115
    alien1_6_y      dw 20
    alien1_6_vivo   dw 1
    
    alien1_7_x      dw 135
    alien1_7_y      dw 20
    alien1_7_vivo   dw 1
    
    alien1_8_x      dw 155
    alien1_8_y      dw 20
    alien1_8_vivo   dw 1
    
    alien1_9_x      dw 175
    alien1_9_y      dw 20
    alien1_9_vivo   dw 1
    
    ; ___FILA 2 DE ALIENS (Y = 35)____ 
    alien2_1_x      dw 15
    alien2_1_y      dw 35
    alien2_1_vivo   dw 1
    
    alien2_2_x      dw 35
    alien2_2_y      dw 35
    alien2_2_vivo   dw 1
    
    alien2_3_x      dw 55
    alien2_3_y      dw 35
    alien2_3_vivo   dw 1
    
    alien2_4_x      dw 75
    alien2_4_y      dw 35
    alien2_4_vivo   dw 1
    
    alien2_5_x      dw 95
    alien2_5_y      dw 35
    alien2_5_vivo   dw 1
    
    alien2_6_x      dw 115
    alien2_6_y      dw 35
    alien2_6_vivo   dw 1
    
    alien2_7_x      dw 135
    alien2_7_y      dw 35
    alien2_7_vivo   dw 1
    
    alien2_8_x      dw 155
    alien2_8_y      dw 35
    alien2_8_vivo   dw 1
    
    alien2_9_x      dw 175
    alien2_9_y      dw 35
    alien2_9_vivo   dw 1
    
    ;___FILA 3 DE ALIENS (Y = 50)___
    alien3_1_x      dw 15
    alien3_1_y      dw 50
    alien3_1_vivo   dw 1
    
    alien3_2_x      dw 35
    alien3_2_y      dw 50
    alien3_2_vivo   dw 1
    
    alien3_3_x      dw 55
    alien3_3_y      dw 50
    alien3_3_vivo   dw 1
    
    alien3_4_x      dw 75
    alien3_4_y      dw 50
    alien3_4_vivo   dw 1
    
    alien3_5_x      dw 95
    alien3_5_y      dw 50
    alien3_5_vivo   dw 1
    
    alien3_6_x      dw 115
    alien3_6_y      dw 50
    alien3_6_vivo   dw 1
    
    alien3_7_x      dw 135
    alien3_7_y      dw 50
    alien3_7_vivo   dw 1
    
    alien3_8_x      dw 155
    alien3_8_y      dw 50
    alien3_8_vivo   dw 1
    
    alien3_9_x      dw 175
    alien3_9_y      dw 50
    alien3_9_vivo   dw 1
    
    ;____FILA 4 DE ALIENS (Y = 65)_____
    alien4_1_x      dw 15
    alien4_1_y      dw 65
    alien4_1_vivo   dw 1
    
    alien4_2_x      dw 35
    alien4_2_y      dw 65
    alien4_2_vivo   dw 1
    
    alien4_3_x      dw 55
    alien4_3_y      dw 65
    alien4_3_vivo   dw 1
    
    alien4_4_x      dw 75
    alien4_4_y      dw 65
    alien4_4_vivo   dw 1
    
    alien4_5_x      dw 95
    alien4_5_y      dw 65
    alien4_5_vivo   dw 1
    
    alien4_6_x      dw 115
    alien4_6_y      dw 65
    alien4_6_vivo   dw 1
    
    alien4_7_x      dw 135
    alien4_7_y      dw 65
    alien4_7_vivo   dw 1
    
    alien4_8_x      dw 155
    alien4_8_y      dw 65
    alien4_8_vivo   dw 1
    
    alien4_9_x      dw 175
    alien4_9_y      dw 65
    alien4_9_vivo   dw 1


    ;____Puntaje_________
     
    cangrejos_puntaje_base      dw 10
    pulpos_puntaje_base         dw 20
    calamares_puntaje_base       dw 30

    puntaje_total   dw 0
    puntaje_global  dw 0

    digito_1 db 0
    digito_2 db 0
    digito_3 db 0
    digito_4 db 0
    digito_5 db 0
     
    ;____Barricadas______

    barricadas_dibu  dw 0
    barricada1_x1    dw 60
    barricada1_x2    dw 90
    barricada1_y1    dw 145
    barricada1_y2    dw 160


    barricada2_x1    dw 145
    barricada2_x2    dw 175
    barricada2_y1    dw 145
    barricada2_y2    dw 160

    barricada3_x1    dw 230
    barricada3_x2    dw 260
    barricada3_y1    dw 145
    barricada3_y2    dw 160
   
    ;____Colisiones Barricadas___
    quien_colisono_barricada db 0   ; 1 -> alien _ 2 -> jugador

    
    ;____DIRECCIÓN DE FILA (Compartida por todos los aliens)____
    direccion_fila  dw 1        ; 1 = derecha, -1 = izquierda
    
    ;________JUGADOR_________
    jugador_x       dw 150      ; Posición X del jugador
    jugador_y       dw 140      ; Posición Y del jugador
    jugador_size    dw 20      ; Tamaño del cuadrado del jugador
    jugador_vivo    dw 1
    jugador_vidas   dw 3
   
    opcion_nave     dw 1        ; 1, 2 y 3
    color_nave      db 15
     
    ;____DISPARO_______
    bala_x          dw 0        ; Posición X de la bala
    bala_y          dw 0        ; Posición Y de la bala
    bala_activa     dw 0        ; Estado: 1 = en pantalla, 0 = inactiva
    bala_y_anterior dw 0        ; Guarda y anterior para limpiar bien
    
    ;____DELAYS (CONTROL DE VELOCIDAD)____
    contador_delay_global dw 0
    delay_max            dw 110 ; Velocidad máxima

    cont_vivos_aliens dw 36
    bajar_todas_filas  dw 0

    ;______DISPARO DE ALIENS________
    bala_alien_x          dw 0
    bala_alien_y          dw 0
    bala_alien_activa     dw 0
    bala_alien_y_anterior dw 0
    
    ;______CONTROL DE DISPAROS ALEATORIOS_____
    contador_disparo      dw 0
    delay_disparo         dw 250   ; Frecuencia de disparos
    semilla_random        dw 1234  ; Semilla para números aleatorios

    aux dw 0

    ;_______MENU PRINCIPAL_______
    opcion_menu  dw  0  ; 1: JUGAR, 2:DISEÑO, 3:RANKING

    ;_______MENU GAMEOVER___________
    opcion_seleccionada db 0
    game_over_activo db 0

    ;______Variables de nivel__________
    nivel_actual        dw 1    
    
    delay_max_nivel     dw 110
    nivel_disparo_delay dw 250
    nivel_velocidad_bala dw 2 
    

.CODE
.STARTUP

principal PROC
    call cargar_top_3_archivo
   ; Mostrar menú principal usando la macro
    MENU_PRINCIPAL opcion_menu
    
    ; AX contiene la opción seleccionada
    mov opcion_menu, ax
    
    cmp opcion_menu, 1
    je iniciar_juego
    
    cmp opcion_menu, 2
    je mostras_diseno
    
    cmp opcion_menu, 3
    je mostrar_ranking
    
    jmp salir_juego
   

iniciar_juego:   
    ; Establecer modo gráfico 13h (320x200 píxeles, 256 colores)
    mov ax, 0013h
    int 10h

    mov nivel_actual, 1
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
    cmp jugador_vivo, 0
    je verificar_vidas 
    
    ; ___ VERIFICAR COLISIONES ___
    call verificar_colisiones

    ; ___ VERIFICAR COLISIÓN ALIENS CON JUGADOR ___
    call verificar_colision_aliens_jugador

    ;  VERIFICAR SI NIVEL COMPLETADO 
    cmp cont_vivos_aliens, 0
    je pasar_nivel
   

    ; ___ DIBUJAR ALIENS VIVOS ___
    call dibujar_todos_aliens

       ; DIBUJAR NÚMERO DE NIVEL 
    call dibujar_nivel
    
    ; ___ DIBUJAR BALA DE ALIEN SI ESTÁ ACTIVA ___
    cmp bala_alien_activa, 1
    jne salta_dibujar_bala_alien
    call dibujar_bala_alien
salta_dibujar_bala_alien:

    ;___ DIBUJAR BALA DEL JUGADOR SI ESTÁ ACTIVA ___
    cmp bala_activa, 1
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
    cmp jugador_vidas, 0
    je mostrar_game_over
    jmp reiniciar_juego

pasar_nivel:
    cmp nivel_actual, 10
    je volver_menu
    call control_niveles
    jmp bucle_juego

mostrar_game_over:
    mov ax, 0003h
    int 10h
    
    mov ax, 0013h
    int 10h

    mov ax, puntaje_total
    mov puntaje_global, ax
    call actualizar_top_3
    call MENU_GAMEOVER          ; Mostrar menú y esperar selección
    
    ; Verificar qué opción eligió
    cmp opcion_seleccionada, 0
    je reiniciar_juego          ; Reintentar (volver al juego)
    
    cmp opcion_seleccionada, 1
    je volver_menu_sin_guardar  ; Ya se guardó al entrar al Game Over
    
    cmp opcion_seleccionada, 2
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
    cmp jugador_x, 10
    jle bucle_juego
    sub jugador_x, 2
    jmp bucle_juego

mover_derecha:
    call limpiar_jugador
    mov ax, jugador_x
    add ax, 15
    cmp ax, 310
    jge bucle_juego
    add jugador_x, 2
    jmp bucle_juego

; ___ DISPARO ___

disparar:
    cmp bala_activa, 1
    je bucle_juego
    
    mov ax, jugador_x
    add ax, 5
    mov bala_x, ax
    
    mov ax, jugador_y
    mov bala_y, ax
    mov bala_y_anterior, ax
    
    mov bala_activa, 1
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
    mov ax, puntaje_total
    call actualizar_top_3

volver_menu_sin_guardar:
    mov puntaje_total,0
    mov puntaje_global,0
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
    inc nivel_actual
    sub delay_max_nivel, 8
    sub delay_disparo, 15
    call dibujar_nivel
    call reinicializar_juego
    ret
control_niveles ENDP


dibujar_nivel PROC NEAR
    mov ax, nivel_actual  
    DIGITOS_PUNTAJES ax
    DIBUJAR_N_PE 146, 8, 15, 1
    DIBUJAR_I_PE 151, 8, 15, 1
    DIBUJAR_V_PE 155, 8, 15, 1
    DIBUJAR_E_PE 160, 8, 15, 1
    DIBUJAR_L 165, 8, 15, 1
    DIBUJA_DIGITO digito_5, (174), (7)
    ret
dibujar_nivel ENDP







control_vidas_pantalla PROC
   
    mov ax, jugador_vidas  
    DIGITOS_PUNTAJES ax
    DIBUJA_DIGITO digito_5, 295, 9
    DIBUJAR_CORAZON 280, 8, 4, 2
    ret
control_vidas_pantalla ENDP

; _______________________________
; PROCEDIMIENTOS DE LA BALA (DISPARO)
; _______________________________

actualizar_bala PROC
    cmp bala_activa, 0
    je salida_bala
    
    mov ax, bala_y
    mov bala_y_anterior, ax
    
    sub bala_y, 2
    
    cmp bala_y, 18 ; LIMITE SUPERIOS BALA JUGADOR
    jge salida_bala
    
    mov bala_activa, 0
    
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
    
    mov cx, bala_x
    mov dx, bala_y
    int 10h
    
    mov cx, bala_x
    mov dx, bala_y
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
    
    mov cx, bala_x
    mov dx, bala_y_anterior
    int 10h
    
    mov cx, bala_x
    mov dx, bala_y_anterior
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
    cmp bala_alien_activa, 0
    je salida_bala_alien
    
    mov ax, bala_alien_y
    mov bala_alien_y_anterior, ax
    
    add bala_alien_y, 1          ; Los aliens disparan hacia abajo
    
    cmp bala_alien_y, 200        ; Si llega al fondo
    jl salida_bala_alien
    
    mov bala_alien_activa, 0
    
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
    
    mov cx, bala_alien_x
    mov dx, bala_alien_y
    int 10h
    
    mov cx, bala_alien_x
    mov dx, bala_alien_y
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
    
    mov cx, bala_alien_x
    mov dx, bala_alien_y_anterior
    int 10h
    
    mov cx, bala_alien_x
    mov dx, bala_alien_y_anterior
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
    cmp bala_alien_activa, 1
    je fin_generar_disparo
    
    ; Incrementar contador de disparo
    inc contador_disparo
    mov ax, contador_disparo
    cmp ax, delay_disparo
    jl fin_generar_disparo
    
    ; Reiniciar contador
    mov contador_disparo, 0
    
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

obtener_random PROC
    push bx
    push cx
    push dx
    
    ; Leer el timer del sistema (genera valores pseudo-aleatorios)
    mov ah, 00h
    int 1Ah              ; Devuelve CX:DX = contador de ticks
    
    ; Combinar con la semilla anterior
    mov ax, dx
    add ax, semilla_random
    mov bx, 25173        ; Constante prima
    mul bx
    add ax, 13849        ; Otra constante
    
    mov semilla_random, ax
    
    pop dx
    pop cx
    pop bx
    ret
obtener_random ENDP

; ________________________________________
; SELECCIONAR ALIEN PARA DISPARAR
; ________________________________________

seleccionar_alien_disparador PROC
    ; BX contiene el índice del alien (0-35)
    cmp bx, 0
    je intenta_alien1_1
    cmp bx, 1
    je intenta_alien1_2
    cmp bx, 2
    je intenta_alien1_3
    cmp bx, 3
    je intenta_alien1_4
    cmp bx, 4
    je intenta_alien1_5
    cmp bx, 5
    je intenta_alien1_6
    cmp bx, 6
    je intenta_alien1_7
    cmp bx, 7
    je intenta_alien1_8
    cmp bx, 8
    je intenta_alien1_9
    
    cmp bx, 9
    je intenta_alien2_1
    cmp bx, 10
    je intenta_alien2_2
    cmp bx, 11
    je intenta_alien2_3
    cmp bx, 12
    je intenta_alien2_4
    cmp bx, 13
    je intenta_alien2_5
    cmp bx, 14
    je intenta_alien2_6
    cmp bx, 15
    je intenta_alien2_7
    cmp bx, 16
    je intenta_alien2_8
    cmp bx, 17
    je intenta_alien2_9
    
    cmp bx, 18
    je intenta_alien3_1
    cmp bx, 19
    je intenta_alien3_2
    cmp bx, 20
    je intenta_alien3_3
    cmp bx, 21
    je intenta_alien3_4
    cmp bx, 22
    je intenta_alien3_5
    cmp bx, 23
    je intenta_alien3_6
    cmp bx, 24
    je intenta_alien3_7
    cmp bx, 25
    je intenta_alien3_8
    cmp bx, 26
    je intenta_alien3_9
    
    cmp bx, 27
    je intenta_alien4_1
    cmp bx, 28
    je intenta_alien4_2
    cmp bx, 29
    je intenta_alien4_3
    cmp bx, 30
    je intenta_alien4_4
    cmp bx, 31
    je intenta_alien4_5
    cmp bx, 32
    je intenta_alien4_6
    cmp bx, 33
    je intenta_alien4_7
    cmp bx, 34
    je intenta_alien4_8
    cmp bx, 35
    je intenta_alien4_9
    
    jmp fin_seleccionar_alien

; FILA 1
intenta_alien1_1:
    cmp alien1_1_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_1_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_1_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_2:
    cmp alien1_2_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_2_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_2_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_3:
    cmp alien1_3_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_3_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_3_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_4:
    cmp alien1_4_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_4_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_4_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_5:
    cmp alien1_5_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_5_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_5_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_6:
    cmp alien1_6_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_6_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_6_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_7:
    cmp alien1_7_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_7_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_7_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_8:
    cmp alien1_8_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_8_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_8_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien1_9:
    cmp alien1_9_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien1_9_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien1_9_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

; FILA 2
intenta_alien2_1:
    cmp alien2_1_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_1_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_1_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_2:
    cmp alien2_2_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_2_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_2_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_3:
    cmp alien2_3_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_3_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_3_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_4:
    cmp alien2_4_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_4_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_4_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_5:
    cmp alien2_5_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_5_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_5_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_6:
    cmp alien2_6_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_6_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_6_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_7:
    cmp alien2_7_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_7_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_7_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_8:
    cmp alien2_8_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_8_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_8_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien2_9:
    cmp alien2_9_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien2_9_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien2_9_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

; FILA 3
intenta_alien3_1:
    cmp alien3_1_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_1_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_1_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_2:
    cmp alien3_2_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_2_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_2_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_3:
    cmp alien3_3_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_3_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_3_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_4:
    cmp alien3_4_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_4_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_4_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_5:
    cmp alien3_5_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_5_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_5_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_6:
    cmp alien3_6_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_6_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_6_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_7:
    cmp alien3_7_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_7_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_7_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_8:
    cmp alien3_8_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_8_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_8_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien3_9:
    cmp alien3_9_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien3_9_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien3_9_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

; FILA 4
intenta_alien4_1:
    cmp alien4_1_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_1_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_1_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_2:
    cmp alien4_2_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_2_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_2_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_3:
    cmp alien4_3_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_3_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_3_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_4:
    cmp alien4_4_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_4_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_4_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_5:
    cmp alien4_5_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_5_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_5_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_6:
    cmp alien4_6_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_6_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_6_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_7:
    cmp alien4_7_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_7_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_7_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_8:
    cmp alien4_8_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_8_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_8_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

intenta_alien4_9:
    cmp alien4_9_vivo, 1
    jne fin_seleccionar_alien
    mov ax, alien4_9_x
    add ax, 5
    mov bala_alien_x, ax
    mov ax, alien4_9_y
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1
    jmp fin_seleccionar_alien

    fin_seleccionar_alien:
    ret
seleccionar_alien_disparador ENDP


; _________________________________________
; VERIFICAR COLISIÓN BALA ALIEN CON JUGADOR
; _________________________________________
verificar_colision_jugador PROC
    push ax
    push bx
    
    cmp bala_alien_activa, 0
    je no_colision_jugador
    
    ; Verificar X 
    mov ax, bala_alien_x
    mov bx, jugador_x
    cmp ax, bx
    jl no_colision_jugador
    
    mov ax, bala_alien_x
    mov bx, jugador_x
    add bx, 15            
    cmp ax, bx
    jg no_colision_jugador
    
    ; Verificar Y
    mov ax, bala_alien_y
    mov bx, jugador_y
    cmp ax, bx
    jl no_colision_jugador
    
    mov ax, bala_alien_y
    mov bx, jugador_y
    add bx, 18
    cmp ax, bx
    jg no_colision_jugador
    
    ; COLISIÓOOOOOON
    ; Limpiar la pila antes de salir
    mov jugador_vivo, 0
    dec jugador_vidas
    mov bala_alien_activa, 0
    call control_vidas_pantalla
    jmp no_colision_jugador
    
    
no_colision_jugador:
    pop bx
    pop ax
    ret
verificar_colision_jugador ENDP



; ___ REINICIALIZAR VARIABLES ___

reinicializar_juego PROC
    ; Reiniciar posición del jugador
    mov jugador_x, 150
    mov jugador_y, 170
    mov jugador_vivo, 1
    
    ; Reiniciar balas
    mov bala_activa, 0
    mov bala_alien_activa, 0

; REINICIAR POSICIONES DE ALIENS
; ___FILA 1 DE ALIENS (Y = 20)___
    mov alien1_1_x, 15
    mov alien1_1_y, 20
    mov alien1_1_vivo, 1

    mov alien1_2_x, 35
    mov alien1_2_y, 20
    mov alien1_2_vivo, 1

    mov alien1_3_x, 55
    mov alien1_3_y, 20
    mov alien1_3_vivo, 1

    mov alien1_4_x, 75
    mov alien1_4_y, 20
    mov alien1_4_vivo, 1

    mov alien1_5_x, 95
    mov alien1_5_y, 20
    mov alien1_5_vivo, 1

    mov alien1_6_x, 115
    mov alien1_6_y, 20
    mov alien1_6_vivo, 1

    mov alien1_7_x, 135
    mov alien1_7_y, 20
    mov alien1_7_vivo, 1

    mov alien1_8_x, 155
    mov alien1_8_y, 20
    mov alien1_8_vivo, 1

    mov alien1_9_x, 175
    mov alien1_9_y, 20
    mov alien1_9_vivo, 1


; ___FILA 2 DE ALIENS (Y = 35)___
    mov alien2_1_x, 15
    mov alien2_1_y, 35
    mov alien2_1_vivo, 1

    mov alien2_2_x, 35
    mov alien2_2_y, 35
    mov alien2_2_vivo, 1

    mov alien2_3_x, 55
    mov alien2_3_y, 35
    mov alien2_3_vivo, 1

    mov alien2_4_x, 75
    mov alien2_4_y, 35
    mov alien2_4_vivo, 1

    mov alien2_5_x, 95
    mov alien2_5_y, 35
    mov alien2_5_vivo, 1

    mov alien2_6_x, 115
    mov alien2_6_y, 35
    mov alien2_6_vivo, 1

    mov alien2_7_x, 135
    mov alien2_7_y, 35
    mov alien2_7_vivo, 1

    mov alien2_8_x, 155
    mov alien2_8_y, 35
    mov alien2_8_vivo, 1

    mov alien2_9_x, 175
    mov alien2_9_y, 35
    mov alien2_9_vivo, 1


; ___FILA 3 DE ALIENS (Y = 50)___
    mov alien3_1_x, 15
    mov alien3_1_y, 50
    mov alien3_1_vivo, 1

    mov alien3_2_x, 35
    mov alien3_2_y, 50
    mov alien3_2_vivo, 1

    mov alien3_3_x, 55
    mov alien3_3_y, 50
    mov alien3_3_vivo, 1

    mov alien3_4_x, 75
    mov alien3_4_y, 50
    mov alien3_4_vivo, 1

    mov alien3_5_x, 95
    mov alien3_5_y, 50
    mov alien3_5_vivo, 1

    mov alien3_6_x, 115
    mov alien3_6_y, 50
    mov alien3_6_vivo, 1

    mov alien3_7_x, 135
    mov alien3_7_y, 50
    mov alien3_7_vivo, 1

    mov alien3_8_x, 155
    mov alien3_8_y, 50
    mov alien3_8_vivo, 1

    mov alien3_9_x, 175
    mov alien3_9_y, 50
    mov alien3_9_vivo, 1


; ___FILA 4 DE ALIENS (Y = 65)___
    mov alien4_1_x, 15
    mov alien4_1_y, 65
    mov alien4_1_vivo, 1

    mov alien4_2_x, 35
    mov alien4_2_y, 65
    mov alien4_2_vivo, 1

    mov alien4_3_x, 55
    mov alien4_3_y, 65
    mov alien4_3_vivo, 1

    mov alien4_4_x, 75
    mov alien4_4_y, 65
    mov alien4_4_vivo, 1

    mov alien4_5_x, 95
    mov alien4_5_y, 65
    mov alien4_5_vivo, 1

    mov alien4_6_x, 115
    mov alien4_6_y, 65
    mov alien4_6_vivo, 1

    mov alien4_7_x, 135
    mov alien4_7_y, 65
    mov alien4_7_vivo, 1

    mov alien4_8_x, 155
    mov alien4_8_y, 65
    mov alien4_8_vivo, 1

    mov alien4_9_x, 175
    mov alien4_9_y, 65
    mov alien4_9_vivo, 1
    
    ; Reiniciar contadores
    mov cont_vivos_aliens, 36
    mov contador_delay_global, 0
    mov contador_disparo, 0
    mov direccion_fila, 1
    mov barricadas_dibu, 0
    
    mov ax, delay_max_nivel
    mov delay_max, ax 
    mov ax, delay_disparo
    mov nivel_disparo_delay, ax 
    xor ax, ax
    call control_vidas_pantalla
    
    ret
reinicializar_juego ENDP


control_puntaje PROC
    mov ax, puntaje_total  
    DIGITOS_PUNTAJES ax
    DIBUJAR_PUNTAJE digito_1, digito_2, digito_3, digito_4, digito_5, 20, 9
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