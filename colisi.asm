; ======================================
; ARCHIVO DE PARA MANEJO DE COLISIONES
; ======================================


; ________________________________________
; MACRO PARA VERIFICAR COLISIÓN CON CADA ALIEN
; ________________________________________

MACRO_COLISION_ALIEN_JUGADOR MACRO alien_x, alien_y, alien_ancho
    LOCAL no_colision_x, no_colision_y, hay_colision
    
    ; Verificar si X del alien se superpone con X del jugador
    mov ax, alien_x             
    mov bx, jugador_x          
    add bx, 10                 
    
    cmp ax, bx                  
    jge no_colision_x
    
    mov ax, alien_x             
    add ax, alien_ancho         
    mov bx, jugador_x           
    
    cmp ax, bx                  
    jle no_colision_x
    
    ; Verificar si Y del alien se superpone con Y del jugador
    mov ax, alien_y            
    mov bx, jugador_y           
    add bx, 10                  
    
    cmp ax, bx                  
    jge no_colision_y
    
    mov ax, alien_y          
    add ax, 8                  
    mov bx, jugador_y          
    
    cmp ax, bx                 
    jle no_colision_y
    
    ; COLISIÓN DETECTADA
    mov jugador_vivo, 0         ; Marcar jugador como muerto
    dec jugador_vidas           ; Restar una vida
    call control_vidas_pantalla ; Actualizar pantalla de vidas
    
    jmp fin_macro_colision
    
no_colision_x:
    jmp fin_macro_colision
    
no_colision_y:
    jmp fin_macro_colision

fin_macro_colision:
ENDM



; Macro para verificar colisión de bala con alien
VERIFICAR_COLISION_MACRO MACRO alien_x, alien_y, alien_vivo, puntaje_base
    LOCAL no_colision, aumentar_velocidades
    
    push ax
    push bx
    
    mov ax, bala_x
    mov bx, alien_x
    add bx, 1
    cmp ax, bx
    jl no_colision
    
    mov ax, bala_x
    mov bx, alien_x
    add bx, 8
    cmp ax, bx
    jg no_colision
    
    mov ax, bala_y
    mov bx, alien_y
    cmp ax, bx
    jl no_colision
    
    mov ax, bala_y
    mov bx, alien_y
    add bx, 6
    cmp ax, bx
    jg no_colision

    
    ; ¡COLISIÓN DETECTADA!
    LIMPIAR_ALIEN alien_x, alien_y 
    mov alien_vivo, 0
    dec cont_vivos_aliens
    call limpiar_bala
    mov bala_activa, 0
    ;Puntaje
    mov ax, puntaje_base 
    add puntaje_total, ax
    call control_puntaje
    ;Verificar delay minima
    cmp delay_max, 5
    jg aumentar_velocidades
   
    jmp no_colision


aumentar_velocidades:
    sub delay_max, 3
    sub delay_disparo, 3
       
no_colision:
    pop bx
    pop ax
ENDM


LIMPIAR_ALIEN MACRO alien_x, alien_y
    LOCAL limpia_y, limpia_x, limpia_siguiente, limpia_done
    
    push ax
    push cx
    push dx
    push si
    push di
    
    mov ah, 0Ch
    mov al, 00h         ; Color negro (borra)
    mov bh, 0
    
    mov cx, alien_x
    mov dx, alien_y
    mov si, 0
    
limpia_y:
    cmp si, 8
    jge limpia_done
    
    mov di, 0
    mov cx, alien_x
    
limpia_x:
    cmp di, 12
    jge limpia_siguiente
    
    int 10h
    inc cx
    inc di
    jmp limpia_x
    
limpia_siguiente:
    inc dx
    inc si
    jmp limpia_y
    
limpia_done:
    pop di
    pop si
    pop dx
    pop cx
    pop ax
ENDM


.code

CALL_VERIFICAR_COLISION MACRO proc_colision
    call proc_colision
    cmp bala_activa, 0
    je salida_colisiones
ENDM

CALL_COLISION_ALIEN MACRO proc_colision
    call proc_colision
    cmp jugador_vivo, 0
    je fin_check_aliens
ENDM

; ______________________________________________________________
; VERIFICAR COLISIÓN ALIENS CON JUGADOR
; ____________________________________________________________________
; Este procedimiento revisa si algún alien vivo colisiona con el jugador
; Si hay colisión: jugador pierde una vida y se reinicia la posición

verificar_colision_aliens_jugador PROC
    push ax
    push bx
    push cx
    push dx
    
    ; FILA 1
    cmp alien1_1_vivo, 1
    jne check_a1_2
    CALL_COLISION_ALIEN colision_alien1_1
check_a1_2:
    cmp alien1_2_vivo, 1
    jne check_a1_3
    CALL_COLISION_ALIEN colision_alien1_2
check_a1_3:
    cmp alien1_3_vivo, 1
    jne check_a1_4
    CALL_COLISION_ALIEN colision_alien1_3
check_a1_4:
    cmp alien1_4_vivo, 1
    jne check_a1_5
    CALL_COLISION_ALIEN colision_alien1_4
check_a1_5:
    cmp alien1_5_vivo, 1
    jne check_a1_6
    CALL_COLISION_ALIEN colision_alien1_5
check_a1_6:
    cmp alien1_6_vivo, 1
    jne check_a1_7
    CALL_COLISION_ALIEN colision_alien1_6
check_a1_7:
    cmp alien1_7_vivo, 1
    jne check_a1_8
    CALL_COLISION_ALIEN colision_alien1_7
check_a1_8:
    cmp alien1_8_vivo, 1
    jne check_a1_9
    CALL_COLISION_ALIEN colision_alien1_8
check_a1_9:
    cmp alien1_9_vivo, 1
    jne check_a2_1
    CALL_COLISION_ALIEN colision_alien1_9
    
    ; FILA 2
check_a2_1:
    cmp alien2_1_vivo, 1
    jne check_a2_2
    CALL_COLISION_ALIEN colision_alien2_1
check_a2_2:
    cmp alien2_2_vivo, 1
    jne check_a2_3
    CALL_COLISION_ALIEN colision_alien2_2
check_a2_3:
    cmp alien2_3_vivo, 1
    jne check_a2_4
    CALL_COLISION_ALIEN colision_alien2_3
check_a2_4:
    cmp alien2_4_vivo, 1
    jne check_a2_5
    CALL_COLISION_ALIEN colision_alien2_4
check_a2_5:
    cmp alien2_5_vivo, 1
    jne check_a2_6
    CALL_COLISION_ALIEN colision_alien2_5
check_a2_6:
    cmp alien2_6_vivo, 1
    jne check_a2_7
    CALL_COLISION_ALIEN colision_alien2_6
check_a2_7:
    cmp alien2_7_vivo, 1
    jne check_a2_8
    CALL_COLISION_ALIEN colision_alien2_7
check_a2_8:
    cmp alien2_8_vivo, 1
    jne check_a2_9
    CALL_COLISION_ALIEN colision_alien2_8
check_a2_9:
    cmp alien2_9_vivo, 1
    jne check_a3_1
    CALL_COLISION_ALIEN colision_alien2_9
    
    ; FILA 3
check_a3_1:
    cmp alien3_1_vivo, 1
    jne check_a3_2
    CALL_COLISION_ALIEN colision_alien3_1
check_a3_2:
    cmp alien3_2_vivo, 1
    jne check_a3_3
    CALL_COLISION_ALIEN colision_alien3_2
check_a3_3:
    cmp alien3_3_vivo, 1
    jne check_a3_4
    CALL_COLISION_ALIEN colision_alien3_3
check_a3_4:
    cmp alien3_4_vivo, 1
    jne check_a3_5
    CALL_COLISION_ALIEN colision_alien3_4
check_a3_5:
    cmp alien3_5_vivo, 1
    jne check_a3_6
    CALL_COLISION_ALIEN colision_alien3_5
check_a3_6:
    cmp alien3_6_vivo, 1
    jne check_a3_7
    CALL_COLISION_ALIEN colision_alien3_6
check_a3_7:
    cmp alien3_7_vivo, 1
    jne check_a3_8
    CALL_COLISION_ALIEN colision_alien3_7
check_a3_8:
    cmp alien3_8_vivo, 1
    jne check_a3_9
    CALL_COLISION_ALIEN colision_alien3_8
check_a3_9:
    cmp alien3_9_vivo, 1
    jne check_a4_1
    CALL_COLISION_ALIEN colision_alien3_9
    
    ; FILA 4
check_a4_1:
    cmp alien4_1_vivo, 1
    jne check_a4_2
    CALL_COLISION_ALIEN colision_alien4_1
check_a4_2:
    cmp alien4_2_vivo, 1
    jne check_a4_3
    CALL_COLISION_ALIEN colision_alien4_2
check_a4_3:
    cmp alien4_3_vivo, 1
    jne check_a4_4
    CALL_COLISION_ALIEN colision_alien4_3
check_a4_4:
    cmp alien4_4_vivo, 1
    jne check_a4_5
    CALL_COLISION_ALIEN colision_alien4_4
check_a4_5:
    cmp alien4_5_vivo, 1
    jne check_a4_6
    CALL_COLISION_ALIEN colision_alien4_5
check_a4_6:
    cmp alien4_6_vivo, 1
    jne check_a4_7
    CALL_COLISION_ALIEN colision_alien4_6
check_a4_7:
    cmp alien4_7_vivo, 1
    jne check_a4_8
    CALL_COLISION_ALIEN colision_alien4_7
check_a4_8:
    cmp alien4_8_vivo, 1
    jne check_a4_9
    CALL_COLISION_ALIEN colision_alien4_8
check_a4_9:
    cmp alien4_9_vivo, 1
    jne fin_check_aliens
    CALL_COLISION_ALIEN colision_alien4_9
    
fin_check_aliens:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
verificar_colision_aliens_jugador ENDP


; ________________________________________
; PROCEDIMIENTOS INDIVIDUALES DE COLISIÓN
; ________________________________________

; FILA 1
colision_alien1_1 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_1_x, alien1_1_y, 10
    ret
colision_alien1_1 ENDP

colision_alien1_2 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_2_x, alien1_2_y, 10
    ret
colision_alien1_2 ENDP

colision_alien1_3 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_3_x, alien1_3_y, 10
    ret
colision_alien1_3 ENDP

colision_alien1_4 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_4_x, alien1_4_y, 10
    ret
colision_alien1_4 ENDP

colision_alien1_5 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_5_x, alien1_5_y, 10
    ret
colision_alien1_5 ENDP

colision_alien1_6 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_6_x, alien1_6_y, 10
    ret
colision_alien1_6 ENDP

colision_alien1_7 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_7_x, alien1_7_y, 10
    ret
colision_alien1_7 ENDP

colision_alien1_8 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_8_x, alien1_8_y, 10
    ret
colision_alien1_8 ENDP

colision_alien1_9 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien1_9_x, alien1_9_y, 10
    ret
colision_alien1_9 ENDP

; FILA 2
colision_alien2_1 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_1_x, alien2_1_y, 10
    ret
colision_alien2_1 ENDP

colision_alien2_2 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_2_x, alien2_2_y, 10
    ret
colision_alien2_2 ENDP

colision_alien2_3 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_3_x, alien2_3_y, 10
    ret
colision_alien2_3 ENDP

colision_alien2_4 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_4_x, alien2_4_y, 10
    ret
colision_alien2_4 ENDP

colision_alien2_5 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_5_x, alien2_5_y, 10
    ret
colision_alien2_5 ENDP

colision_alien2_6 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_6_x, alien2_6_y, 10
    ret
colision_alien2_6 ENDP

colision_alien2_7 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_7_x, alien2_7_y, 10
    ret
colision_alien2_7 ENDP

colision_alien2_8 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_8_x, alien2_8_y, 10
    ret
colision_alien2_8 ENDP

colision_alien2_9 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien2_9_x, alien2_9_y, 10
    ret
colision_alien2_9 ENDP

; FILA 3
colision_alien3_1 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_1_x, alien3_1_y, 10
    ret
colision_alien3_1 ENDP

colision_alien3_2 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_2_x, alien3_2_y, 10
    ret
colision_alien3_2 ENDP

colision_alien3_3 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_3_x, alien3_3_y, 10
    ret
colision_alien3_3 ENDP

colision_alien3_4 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_4_x, alien3_4_y, 10
    ret
colision_alien3_4 ENDP

colision_alien3_5 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_5_x, alien3_5_y, 10
    ret
colision_alien3_5 ENDP

colision_alien3_6 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_6_x, alien3_6_y, 10
    ret
colision_alien3_6 ENDP

colision_alien3_7 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_7_x, alien3_7_y, 10
    ret
colision_alien3_7 ENDP

colision_alien3_8 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_8_x, alien3_8_y, 10
    ret
colision_alien3_8 ENDP

colision_alien3_9 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien3_9_x, alien3_9_y, 10
    ret
colision_alien3_9 ENDP

; FILA 4
colision_alien4_1 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_1_x, alien4_1_y, 10
    ret
colision_alien4_1 ENDP

colision_alien4_2 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_2_x, alien4_2_y, 10
    ret
colision_alien4_2 ENDP

colision_alien4_3 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_3_x, alien4_3_y, 10
    ret
colision_alien4_3 ENDP

colision_alien4_4 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_4_x, alien4_4_y, 10
    ret
colision_alien4_4 ENDP

colision_alien4_5 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_5_x, alien4_5_y, 10
    ret
colision_alien4_5 ENDP

colision_alien4_6 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_6_x, alien4_6_y, 10
    ret
colision_alien4_6 ENDP

colision_alien4_7 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_7_x, alien4_7_y, 10
    ret
colision_alien4_7 ENDP

colision_alien4_8 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_8_x, alien4_8_y, 10
    ret
colision_alien4_8 ENDP

colision_alien4_9 PROC
    MACRO_COLISION_ALIEN_JUGADOR alien4_9_x, alien4_9_y, 10
    ret
colision_alien4_9 ENDP



; ________________________________________
; PROCEDIMIENTOS DE COLISIONES DE ALIEENS
; ________________________________________

verificar_colisiones PROC
    cmp bala_activa, 0
    je salida_colisiones
    
    ; FILA 1
    cmp alien1_1_vivo, 1
    jne ver_a1_2
    CALL_VERIFICAR_COLISION verificar_colision_alien1_1
ver_a1_2:
    cmp alien1_2_vivo, 1
    jne ver_a1_3
    CALL_VERIFICAR_COLISION verificar_colision_alien1_2
ver_a1_3:
    cmp alien1_3_vivo, 1
    jne ver_a1_4
    CALL_VERIFICAR_COLISION verificar_colision_alien1_3
ver_a1_4:
    cmp alien1_4_vivo, 1
    jne ver_a1_5
    CALL_VERIFICAR_COLISION verificar_colision_alien1_4
ver_a1_5:
    cmp alien1_5_vivo, 1
    jne ver_a1_6
    CALL_VERIFICAR_COLISION verificar_colision_alien1_5
ver_a1_6:
    cmp alien1_6_vivo, 1
    jne ver_a1_7
    CALL_VERIFICAR_COLISION verificar_colision_alien1_6
ver_a1_7:
    cmp alien1_7_vivo, 1
    jne ver_a1_8
    CALL_VERIFICAR_COLISION verificar_colision_alien1_7
ver_a1_8:
    cmp alien1_8_vivo, 1
    jne ver_a1_9
    CALL_VERIFICAR_COLISION verificar_colision_alien1_8
ver_a1_9:
    cmp alien1_9_vivo, 1
    jne ver_a2_1
    CALL_VERIFICAR_COLISION verificar_colision_alien1_9
    
    ; FILA 2
ver_a2_1:
    cmp alien2_1_vivo, 1
    jne ver_a2_2
    CALL_VERIFICAR_COLISION verificar_colision_alien2_1
ver_a2_2:
    cmp alien2_2_vivo, 1
    jne ver_a2_3
    CALL_VERIFICAR_COLISION verificar_colision_alien2_2
ver_a2_3:
    cmp alien2_3_vivo, 1
    jne ver_a2_4
    CALL_VERIFICAR_COLISION verificar_colision_alien2_3
ver_a2_4:
    cmp alien2_4_vivo, 1
    jne ver_a2_5
    CALL_VERIFICAR_COLISION verificar_colision_alien2_4
ver_a2_5:
    cmp alien2_5_vivo, 1
    jne ver_a2_6
    CALL_VERIFICAR_COLISION verificar_colision_alien2_5
ver_a2_6:
    cmp alien2_6_vivo, 1
    jne ver_a2_7
    CALL_VERIFICAR_COLISION verificar_colision_alien2_6
ver_a2_7:
    cmp alien2_7_vivo, 1
    jne ver_a2_8
    CALL_VERIFICAR_COLISION verificar_colision_alien2_7
ver_a2_8:
    cmp alien2_8_vivo, 1
    jne ver_a2_9
    CALL_VERIFICAR_COLISION verificar_colision_alien2_8
ver_a2_9:
    cmp alien2_9_vivo, 1
    jne ver_a3_1
    CALL_VERIFICAR_COLISION verificar_colision_alien2_9
    
    ; FILA 3
ver_a3_1:
    cmp alien3_1_vivo, 1
    jne ver_a3_2
    CALL_VERIFICAR_COLISION verificar_colision_alien3_1
ver_a3_2:
    cmp alien3_2_vivo, 1
    jne ver_a3_3
    CALL_VERIFICAR_COLISION verificar_colision_alien3_2
ver_a3_3:
    cmp alien3_3_vivo, 1
    jne ver_a3_4
    CALL_VERIFICAR_COLISION verificar_colision_alien3_3
ver_a3_4:
    cmp alien3_4_vivo, 1
    jne ver_a3_5
    CALL_VERIFICAR_COLISION verificar_colision_alien3_4
ver_a3_5:
    cmp alien3_5_vivo, 1
    jne ver_a3_6
    CALL_VERIFICAR_COLISION verificar_colision_alien3_5
ver_a3_6:
    cmp alien3_6_vivo, 1
    jne ver_a3_7
    CALL_VERIFICAR_COLISION verificar_colision_alien3_6
ver_a3_7:
    cmp alien3_7_vivo, 1
    jne ver_a3_8
    CALL_VERIFICAR_COLISION verificar_colision_alien3_7
ver_a3_8:
    cmp alien3_8_vivo, 1
    jne ver_a3_9
    CALL_VERIFICAR_COLISION verificar_colision_alien3_8
ver_a3_9:
    cmp alien3_9_vivo, 1
    jne ver_a4_1
    CALL_VERIFICAR_COLISION verificar_colision_alien3_9
    
    ; FILA 4
ver_a4_1:
    cmp alien4_1_vivo, 1
    jne ver_a4_2
    CALL_VERIFICAR_COLISION verificar_colision_alien4_1
ver_a4_2:
    cmp alien4_2_vivo, 1
    jne ver_a4_3
    CALL_VERIFICAR_COLISION verificar_colision_alien4_2
ver_a4_3:
    cmp alien4_3_vivo, 1
    jne ver_a4_4
    CALL_VERIFICAR_COLISION verificar_colision_alien4_3
ver_a4_4:
    cmp alien4_4_vivo, 1
    jne ver_a4_5
    CALL_VERIFICAR_COLISION verificar_colision_alien4_4
ver_a4_5:
    cmp alien4_5_vivo, 1
    jne ver_a4_6
    CALL_VERIFICAR_COLISION verificar_colision_alien4_5
ver_a4_6:
    cmp alien4_6_vivo, 1
    jne ver_a4_7
    CALL_VERIFICAR_COLISION verificar_colision_alien4_6
ver_a4_7:
    cmp alien4_7_vivo, 1
    jne ver_a4_8
    CALL_VERIFICAR_COLISION verificar_colision_alien4_7
ver_a4_8:
    cmp alien4_8_vivo, 1
    jne ver_a4_9
    CALL_VERIFICAR_COLISION verificar_colision_alien4_8
ver_a4_9:
    cmp alien4_9_vivo, 1
    jne salida_colisiones
    CALL_VERIFICAR_COLISION verificar_colision_alien4_9
    
salida_colisiones:
    ret
verificar_colisiones ENDP



; FILA 1 - Procedimientos de colisión
verificar_colision_alien1_1 PROC
    VERIFICAR_COLISION_MACRO alien1_1_x, alien1_1_y, alien1_1_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_1 ENDP

verificar_colision_alien1_2 PROC
    VERIFICAR_COLISION_MACRO alien1_2_x, alien1_2_y, alien1_2_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_2 ENDP

verificar_colision_alien1_3 PROC
    VERIFICAR_COLISION_MACRO alien1_3_x, alien1_3_y, alien1_3_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_3 ENDP

verificar_colision_alien1_4 PROC
    VERIFICAR_COLISION_MACRO alien1_4_x, alien1_4_y, alien1_4_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_4 ENDP

verificar_colision_alien1_5 PROC
    VERIFICAR_COLISION_MACRO alien1_5_x, alien1_5_y, alien1_5_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_5 ENDP

verificar_colision_alien1_6 PROC
    VERIFICAR_COLISION_MACRO alien1_6_x, alien1_6_y, alien1_6_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_6 ENDP

verificar_colision_alien1_7 PROC
    VERIFICAR_COLISION_MACRO alien1_7_x, alien1_7_y, alien1_7_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_7 ENDP

verificar_colision_alien1_8 PROC
    VERIFICAR_COLISION_MACRO alien1_8_x, alien1_8_y, alien1_8_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_8 ENDP

verificar_colision_alien1_9 PROC
    VERIFICAR_COLISION_MACRO alien1_9_x, alien1_9_y, alien1_9_vivo, calamares_puntaje_base
    ret
verificar_colision_alien1_9 ENDP

; FILA 2 - Procedimientos de colisión
verificar_colision_alien2_1 PROC
    VERIFICAR_COLISION_MACRO alien2_1_x, alien2_1_y, alien2_1_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_1 ENDP

verificar_colision_alien2_2 PROC
    VERIFICAR_COLISION_MACRO alien2_2_x, alien2_2_y, alien2_2_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_2 ENDP

verificar_colision_alien2_3 PROC
    VERIFICAR_COLISION_MACRO alien2_3_x, alien2_3_y, alien2_3_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_3 ENDP

verificar_colision_alien2_4 PROC
    VERIFICAR_COLISION_MACRO alien2_4_x, alien2_4_y, alien2_4_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_4 ENDP

verificar_colision_alien2_5 PROC
    VERIFICAR_COLISION_MACRO alien2_5_x, alien2_5_y, alien2_5_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_5 ENDP

verificar_colision_alien2_6 PROC
    VERIFICAR_COLISION_MACRO alien2_6_x, alien2_6_y, alien2_6_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_6 ENDP

verificar_colision_alien2_7 PROC
    VERIFICAR_COLISION_MACRO alien2_7_x, alien2_7_y, alien2_7_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_7 ENDP

verificar_colision_alien2_8 PROC
    VERIFICAR_COLISION_MACRO alien2_8_x, alien2_8_y, alien2_8_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_8 ENDP

verificar_colision_alien2_9 PROC
    VERIFICAR_COLISION_MACRO alien2_9_x, alien2_9_y, alien2_9_vivo, pulpos_puntaje_base
    ret
verificar_colision_alien2_9 ENDP

; FILA 3 - Procedimientos de colisión
verificar_colision_alien3_1 PROC
    VERIFICAR_COLISION_MACRO alien3_1_x, alien3_1_y, alien3_1_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_1 ENDP

verificar_colision_alien3_2 PROC
    VERIFICAR_COLISION_MACRO alien3_2_x, alien3_2_y, alien3_2_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_2 ENDP

verificar_colision_alien3_3 PROC
    VERIFICAR_COLISION_MACRO alien3_3_x, alien3_3_y, alien3_3_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_3 ENDP

verificar_colision_alien3_4 PROC
    VERIFICAR_COLISION_MACRO alien3_4_x, alien3_4_y, alien3_4_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_4 ENDP

verificar_colision_alien3_5 PROC
    VERIFICAR_COLISION_MACRO alien3_5_x, alien3_5_y, alien3_5_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_5 ENDP

verificar_colision_alien3_6 PROC
    VERIFICAR_COLISION_MACRO alien3_6_x, alien3_6_y, alien3_6_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_6 ENDP

verificar_colision_alien3_7 PROC
    VERIFICAR_COLISION_MACRO alien3_7_x, alien3_7_y, alien3_7_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_7 ENDP

verificar_colision_alien3_8 PROC
    VERIFICAR_COLISION_MACRO alien3_8_x, alien3_8_y, alien3_8_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_8 ENDP

verificar_colision_alien3_9 PROC
    VERIFICAR_COLISION_MACRO alien3_9_x, alien3_9_y, alien3_9_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien3_9 ENDP

; FILA 4 - Procedimientos de colisión
verificar_colision_alien4_1 PROC
    VERIFICAR_COLISION_MACRO alien4_1_x, alien4_1_y, alien4_1_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_1 ENDP

verificar_colision_alien4_2 PROC
    VERIFICAR_COLISION_MACRO alien4_2_x, alien4_2_y, alien4_2_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_2 ENDP

verificar_colision_alien4_3 PROC
    VERIFICAR_COLISION_MACRO alien4_3_x, alien4_3_y, alien4_3_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_3 ENDP

verificar_colision_alien4_4 PROC
    VERIFICAR_COLISION_MACRO alien4_4_x, alien4_4_y, alien4_4_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_4 ENDP

verificar_colision_alien4_5 PROC
    VERIFICAR_COLISION_MACRO alien4_5_x, alien4_5_y, alien4_5_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_5 ENDP

verificar_colision_alien4_6 PROC
    VERIFICAR_COLISION_MACRO alien4_6_x, alien4_6_y, alien4_6_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_6 ENDP

verificar_colision_alien4_7 PROC
    VERIFICAR_COLISION_MACRO alien4_7_x, alien4_7_y, alien4_7_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_7 ENDP

verificar_colision_alien4_8 PROC
    VERIFICAR_COLISION_MACRO alien4_8_x, alien4_8_y, alien4_8_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_8 ENDP

verificar_colision_alien4_9 PROC
    VERIFICAR_COLISION_MACRO alien4_9_x, alien4_9_y, alien4_9_vivo, cangrejos_puntaje_base
    ret
verificar_colision_alien4_9 ENDP