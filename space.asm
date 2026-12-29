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


    alien_x dw 36 dup(?)
    alien_y dw 36 dup(?)
    alien_vivo dw 36 dup(?)

    alien1_1_x EQU alien_x[0]
    alien1_1_y EQU alien_y[0]
    alien1_1_vivo EQU alien_vivo[0]
    alien1_2_x EQU alien_x[1]
    alien1_2_y EQU alien_y[1]
    alien1_2_vivo EQU alien_vivo[1]
    alien1_3_x EQU alien_x[2]
    alien1_3_y EQU alien_y[2]
    alien1_3_vivo EQU alien_vivo[2]
    alien1_4_x EQU alien_x[3]
    alien1_4_y EQU alien_y[3]
    alien1_4_vivo EQU alien_vivo[3]
    alien1_5_x EQU alien_x[4]
    alien1_5_y EQU alien_y[4]
    alien1_5_vivo EQU alien_vivo[4]
    alien1_6_x EQU alien_x[5]
    alien1_6_y EQU alien_y[5]
    alien1_6_vivo EQU alien_vivo[5]
    alien1_7_x EQU alien_x[6]
    alien1_7_y EQU alien_y[6]
    alien1_7_vivo EQU alien_vivo[6]
    alien1_8_x EQU alien_x[7]
    alien1_8_y EQU alien_y[7]
    alien1_8_vivo EQU alien_vivo[7]
    alien1_9_x EQU alien_x[8]
    alien1_9_y EQU alien_y[8]
    alien1_9_vivo EQU alien_vivo[8]
    alien2_1_x EQU alien_x[9]
    alien2_1_y EQU alien_y[9]
    alien2_1_vivo EQU alien_vivo[9]
    alien2_2_x EQU alien_x[10]
    alien2_2_y EQU alien_y[10]
    alien2_2_vivo EQU alien_vivo[10]
    alien2_3_x EQU alien_x[11]
    alien2_3_y EQU alien_y[11]
    alien2_3_vivo EQU alien_vivo[11]
    alien2_4_x EQU alien_x[12]
    alien2_4_y EQU alien_y[12]
    alien2_4_vivo EQU alien_vivo[12]
    alien2_5_x EQU alien_x[13]
    alien2_5_y EQU alien_y[13]
    alien2_5_vivo EQU alien_vivo[13]
    alien2_6_x EQU alien_x[14]
    alien2_6_y EQU alien_y[14]
    alien2_6_vivo EQU alien_vivo[14]
    alien2_7_x EQU alien_x[15]
    alien2_7_y EQU alien_y[15]
    alien2_7_vivo EQU alien_vivo[15]
    alien2_8_x EQU alien_x[16]
    alien2_8_y EQU alien_y[16]
    alien2_8_vivo EQU alien_vivo[16]
    alien2_9_x EQU alien_x[17]
    alien2_9_y EQU alien_y[17]
    alien2_9_vivo EQU alien_vivo[17]
    alien3_1_x EQU alien_x[18]
    alien3_1_y EQU alien_y[18]
    alien3_1_vivo EQU alien_vivo[18]
    alien3_2_x EQU alien_x[19]
    alien3_2_y EQU alien_y[19]
    alien3_2_vivo EQU alien_vivo[19]
    alien3_3_x EQU alien_x[20]
    alien3_3_y EQU alien_y[20]
    alien3_3_vivo EQU alien_vivo[20]
    alien3_4_x EQU alien_x[21]
    alien3_4_y EQU alien_y[21]
    alien3_4_vivo EQU alien_vivo[21]
    alien3_5_x EQU alien_x[22]
    alien3_5_y EQU alien_y[22]
    alien3_5_vivo EQU alien_vivo[22]
    alien3_6_x EQU alien_x[23]
    alien3_6_y EQU alien_y[23]
    alien3_6_vivo EQU alien_vivo[23]
    alien3_7_x EQU alien_x[24]
    alien3_7_y EQU alien_y[24]
    alien3_7_vivo EQU alien_vivo[24]
    alien3_8_x EQU alien_x[25]
    alien3_8_y EQU alien_y[25]
    alien3_8_vivo EQU alien_vivo[25]
    alien3_9_x EQU alien_x[26]
    alien3_9_y EQU alien_y[26]
    alien3_9_vivo EQU alien_vivo[26]
    alien4_1_x EQU alien_x[27]
    alien4_1_y EQU alien_y[27]
    alien4_1_vivo EQU alien_vivo[27]
    alien4_2_x EQU alien_x[28]
    alien4_2_y EQU alien_y[28]
    alien4_2_vivo EQU alien_vivo[28]
    alien4_3_x EQU alien_x[29]
    alien4_3_y EQU alien_y[29]
    alien4_3_vivo EQU alien_vivo[29]
    alien4_4_x EQU alien_x[30]
    alien4_4_y EQU alien_y[30]
    alien4_4_vivo EQU alien_vivo[30]
    alien4_5_x EQU alien_x[31]
    alien4_5_y EQU alien_y[31]
    alien4_5_vivo EQU alien_vivo[31]
    alien4_6_x EQU alien_x[32]
    alien4_6_y EQU alien_y[32]
    alien4_6_vivo EQU alien_vivo[32]
    alien4_7_x EQU alien_x[33]
    alien4_7_y EQU alien_y[33]
    alien4_7_vivo EQU alien_vivo[33]
    alien4_8_x EQU alien_x[34]
    alien4_8_y EQU alien_y[34]
    alien4_8_vivo EQU alien_vivo[34]
    alien4_9_x EQU alien_x[35]
    alien4_9_y EQU alien_y[35]
    alien4_9_vivo EQU alien_vivo[35]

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
    mov bala_alien_x, ax
    mov ax, alien_y[si]
    add ax, 8
    mov bala_alien_y, ax
    mov bala_alien_y_anterior, ax
    mov bala_alien_activa, 1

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
    push ax
    push bx
    push cx
    push dx
    push bp
    push di

    mov jugador_x, 150
    mov jugador_y, 170
    mov jugador_vivo, 1

    mov bala_activa, 0
    mov bala_alien_activa, 0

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

    pop di
    pop bp
    pop dx
    pop cx
    pop bx
    pop ax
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