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





; ______________________________________________________________
; VERIFICAR COLISIÓN ALIENS CON JUGADOR
; ____________________________________________________________________
; Este procedimiento revisa si algún alien vivo colisiona con el jugador
; Si hay colisión: jugador pierde una vida y se reinicia la posición

; Entrada AX=x,CX=y; salida none; preserva AX/BX/CX
verificar_colision_alien_jugador_generico PROC
    push ax
    push bx
    push cx

    mov aux_alien_x, ax
    mov aux_alien_y, cx
    MACRO_COLISION_ALIEN_JUGADOR aux_alien_x, aux_alien_y, 10

    pop cx
    pop bx
    pop ax
    ret
verificar_colision_alien_jugador_generico ENDP


; Entrada none; salida jugador_vivo/vidas; preserva AX/BX/CX/BP
verificar_colision_aliens_jugador PROC
    push ax
    push bx
    push cx
    push bp

    mov bp, 0
verificar_alien_jugador_loop:
    cmp bp, 36
    jge verificar_alien_jugador_done

    mov bx, bp
    shl bx, 1
    cmp alien_vivo[bx], 0
    je verificar_alien_jugador_next

    mov ax, alien_x[bx]
    mov cx, alien_y[bx]
    call verificar_colision_alien_jugador_generico
    cmp jugador_vivo, 0
    je verificar_alien_jugador_done

verificar_alien_jugador_next:
    inc bp
    jmp verificar_alien_jugador_loop

verificar_alien_jugador_done:
    pop bp
    pop cx
    pop bx
    pop ax
    ret
verificar_colision_aliens_jugador ENDP


; ________________________________________
; PROCEDIMIENTOS INDIVIDUALES DE COLISIÓN
; ________________________________________





; ________________________________________
; PROCEDIMIENTOS DE COLISIONES DE ALIEENS
; ________________________________________

; Entrada AX=x,CX=y,SI=offset,BX=puntaje; salida none; preserva all
verificar_colision_alien_generico PROC
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    cmp bala_activa, 0
    je colision_alien_generico_done

    mov aux_alien_x, ax
    mov aux_alien_y, cx
    mov di, bx

    mov bx, bala_x
    mov ax, aux_alien_x
    add ax, 1
    cmp bx, ax
    jl colision_alien_generico_done

    mov ax, aux_alien_x
    add ax, 8
    cmp bx, ax
    jg colision_alien_generico_done

    mov bx, bala_y
    mov ax, aux_alien_y
    cmp bx, ax
    jl colision_alien_generico_done
    add ax, 6
    cmp bx, ax
    jg colision_alien_generico_done

    LIMPIAR_ALIEN aux_alien_x, aux_alien_y
    mov alien_vivo[si], 0
    dec cont_vivos_aliens
    call limpiar_bala
    mov bala_activa, 0
    add puntaje_total, di
    call control_puntaje

    cmp delay_max, 5
    jg aumentar_velocidad_alien
    jmp colision_alien_generico_done

aumentar_velocidad_alien:
    sub delay_max, 3
    sub delay_disparo, 3

colision_alien_generico_done:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
verificar_colision_alien_generico ENDP


; Entrada none; salida bala_activa/puntaje; preserva AX/BX/CX/BP/SI
verificar_colisiones PROC
    push ax
    push bx
    push cx
    push bp
    push si

    cmp bala_activa, 0
    je verificar_colisiones_done

    mov bp, 0
verificar_colision_loop:
    cmp bp, 36
    jge verificar_colisiones_done

    mov bx, bp
    shl bx, 1
    cmp alien_vivo[bx], 0
    je verificar_colision_next

    mov si, bx
    mov ax, alien_x[bx]
    mov cx, alien_y[bx]

    cmp bp, 9
    jb puntaje_calamares
    cmp bp, 18
    jb puntaje_pulpos
    mov bx, cangrejos_puntaje_base
    jmp verificar_colision_call

puntaje_calamares:
    mov bx, calamares_puntaje_base
    jmp verificar_colision_call

puntaje_pulpos:
    mov bx, pulpos_puntaje_base

verificar_colision_call:
    call verificar_colision_alien_generico
    cmp bala_activa, 0
    je verificar_colisiones_done

verificar_colision_next:
    inc bp
    jmp verificar_colision_loop

verificar_colisiones_done:
    pop si
    pop bp
    pop cx
    pop bx
    pop ax
    ret
verificar_colisiones ENDP

