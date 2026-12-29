
; Macro para dibujar alien 1
DIBUJAR_ALIEN MACRO alien_x, alien_y
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 09h      
    mov bh, 0
 
    ; Fila 1
    mov cx, alien_x
    add cx, 5
    mov dx, alien_y
    int 10h

    ; Fila 2
    mov cx, alien_x
    add cx, 3
    mov dx, alien_y
    add dx, 1
    int 10h
    
    mov cx, alien_x
    add cx, 4
    int 10h

    mov cx, alien_x
    add cx, 5
    int 10h

    mov cx, alien_x
    add cx, 6
    int 10h

    mov cx, alien_x
    add cx, 7
    int 10h
    
    ; Fila 3
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 2
    int 10h
    mov cx, alien_x
    add cx, 3
    int 10h
    
    mov cx, alien_x
    add cx, 5
    int 10h
    
    mov cx, alien_x
    add cx, 7
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h
      
    ;Fila 4
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 3
    int 10h
    mov cx, alien_x
    add cx, 3
    int 10h
    mov cx, alien_x
    add cx, 4
    int 10h
    mov cx, alien_x
    add cx, 5
    int 10h
    mov cx, alien_x
    add cx, 6
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h

    ;Fila 5
    mov cx, alien_x
    add cx, 3
    mov dx, alien_y
    add dx, 4
    int 10h
    mov cx, alien_x
    add cx, 5
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h

    ;Fila 7
    mov cx, alien_x
    add cx, 3
    mov dx, alien_y
    add dx, 6
    int 10h
 
    mov cx, alien_x
    add cx, 7
    int 10h

    ;Fila 6
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 5
    int 10h
 
    mov cx, alien_x
    add cx, 8
    int 10h

    pop dx
    pop cx
    pop ax
ENDM

DIBUJAR_ALIEN2 MACRO alien_x, alien_y
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Ah         ; Color verde
    mov bh, 0
    
    ; Fila 1
    mov cx, alien_x
    add cx, 3
    mov dx, alien_y
 
    int 10h
    mov cx, alien_x
    add cx, 4
    int 10h
    mov cx, alien_x
    add cx, 5
    int 10h
    mov cx, alien_x
    add cx, 6
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h
        
    ; Fila 2
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 1
    int 10h
    mov cx, alien_x
    add cx, 5
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h

    ;Fila 3
    mov cx, alien_x
    add cx, 3
    mov dx, alien_y
    add dx, 2
    int 10h
    mov cx, alien_x
    add cx, 4
    int 10h
    mov cx, alien_x
    add cx, 6
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h

    ;Fila 4
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 3
    int 10h
    mov cx, alien_x
    add cx, 3
    int 10h
    mov cx, alien_x
    add cx, 5
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h

       ;Fila 5
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 4
    int 10h
    mov cx, alien_x
    add cx, 3
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h
  
    pop dx
    pop cx
    pop ax
ENDM



; Macro para dibujar alien
DIBUJAR_ALIEN3 MACRO alien_x, alien_y
    push ax
    push cx
    push dx

    mov ah, 0Ch
    mov al, 0Dh         
    mov bh, 0
    
    ; Fila 1
    mov cx, alien_x
    add cx, 3
    mov dx, alien_y
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h

    ; Fila 2
    mov cx, alien_x
    add cx, 4
    mov dx, alien_y
    add dx, 1
    int 10h
    
    mov cx, alien_x
    add cx, 5
    int 10h
    mov cx, alien_x
    add cx, 6
    int 10h

    ; Fila 3
    mov cx, alien_x
    add cx, 3
    mov dx, alien_y
    add dx, 2
    int 10h
    mov cx, alien_x
    add cx, 5
    int 10h 
    mov cx, alien_x
    add cx, 7
    int 10h

    ;Fila 4
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 3
    int 10h
    mov cx, alien_x
    add cx, 3
    int 10h
    mov cx, alien_x
    add cx, 4
    int 10h
    mov cx, alien_x
    add cx, 5
    int 10h
    mov cx, alien_x
    add cx, 6
    int 10h
    mov cx, alien_x
    add cx, 7
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h

    ;Fila 7
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 5
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h

    ;Fila 6
    mov cx, alien_x
    add cx, 2
    mov dx, alien_y
    add dx, 4
    int 10h
    mov cx, alien_x
    add cx, 4
    int 10h
    mov cx, alien_x
    add cx, 6
    int 10h
    mov cx, alien_x
    add cx, 8
    int 10h


    mov al, 0h
    mov cx, alien_x
    add cx, 4
    mov dx, alien_y
    add dx, 2
    int 10h
    mov cx, alien_x
    add cx, 6
    int 10h


    pop dx
    pop cx
    pop ax
ENDM

BAJAR_FILAS_MAC MACRO

    ; FILA 1
    call limpiar_alien1_1
    call limpiar_alien1_2
    call limpiar_alien1_3
    call limpiar_alien1_4
    call limpiar_alien1_5
    call limpiar_alien1_6
    call limpiar_alien1_7
    call limpiar_alien1_8
    call limpiar_alien1_9
    
    ; FILA 2
    call limpiar_alien2_1
    call limpiar_alien2_2
    call limpiar_alien2_3
    call limpiar_alien2_4
    call limpiar_alien2_5
    call limpiar_alien2_6
    call limpiar_alien2_7
    call limpiar_alien2_8
    call limpiar_alien2_9
    
    ; FILA 3
    call limpiar_alien3_1
    call limpiar_alien3_2
    call limpiar_alien3_3
    call limpiar_alien3_4
    call limpiar_alien3_5
    call limpiar_alien3_6
    call limpiar_alien3_7
    call limpiar_alien3_8
    call limpiar_alien3_9
    
    ; FILA 4
    call limpiar_alien4_1
    call limpiar_alien4_2
    call limpiar_alien4_3
    call limpiar_alien4_4
    call limpiar_alien4_5
    call limpiar_alien4_6
    call limpiar_alien4_7
    call limpiar_alien4_8
    call limpiar_alien4_9
    push ax
    
    mov ax, 10
    
    ; FILA 1
    add alien1_1_y, ax
    add alien1_2_y, ax
    add alien1_3_y, ax
    add alien1_4_y, ax
    add alien1_5_y, ax
    add alien1_6_y, ax
    add alien1_7_y, ax
    add alien1_8_y, ax
    add alien1_9_y, ax
    
    ; FILA 2
    add alien2_1_y, ax
    add alien2_2_y, ax
    add alien2_3_y, ax
    add alien2_4_y, ax
    add alien2_5_y, ax
    add alien2_6_y, ax
    add alien2_7_y, ax
    add alien2_8_y, ax
    add alien2_9_y, ax
    
    ; FILA 3
    add alien3_1_y, ax
    add alien3_2_y, ax
    add alien3_3_y, ax
    add alien3_4_y, ax
    add alien3_5_y, ax
    add alien3_6_y, ax
    add alien3_7_y, ax
    add alien3_8_y, ax
    add alien3_9_y, ax
    
    ; FILA 4
    add alien4_1_y, ax
    add alien4_2_y, ax
    add alien4_3_y, ax
    add alien4_4_y, ax
    add alien4_5_y, ax
    add alien4_6_y, ax
    add alien4_7_y, ax
    add alien4_8_y, ax
    add alien4_9_y, ax
    
    pop ax
ENDM



.code

; ______________________________________________
; PROCEDIMIENTO PARA DIBUJAR TODOS LOS ALIENS
; _______________________________________________

dibujar_todos_aliens PROC
    push ax
    push bx
    push cx
    push si

    mov si, 0
dibujar_alien_loop:
    cmp si, 36
    jge dibujar_alien_done

    mov bx, si
    shl bx, 1
    cmp alien_vivo[bx], 1
    jne dibujar_alien_next

    mov ax, alien_x[bx]
    mov cx, alien_y[bx]

    cmp si, 9
    jb dibujar_tipo_1
    cmp si, 18
    jb dibujar_tipo_2
    call dibujar_alien3_pro
    jmp dibujar_alien_next

dibujar_tipo_1:
    call dibujar_alien_pro
    jmp dibujar_alien_next

dibujar_tipo_2:
    call dibujar_alien2_pro

dibujar_alien_next:
    inc si
    jmp dibujar_alien_loop

dibujar_alien_done:
    pop si
    pop cx
    pop bx
    pop ax
    ret
dibujar_todos_aliens ENDP

;__________________________________________________
; METODOS QUE LLAMAN LAS MACROS DE DIBUJO DE ALIENS
;__________________________________________________
dibujar_alien_pro PROC NEAR
    mov aux_alien_x, ax
    mov aux_alien_y, cx
    DIBUJAR_ALIEN aux_alien_x, aux_alien_y
    ret
dibujar_alien_pro ENDP

dibujar_alien2_pro PROC NEAR
    mov aux_alien_x, ax
    mov aux_alien_y, cx
    DIBUJAR_ALIEN2 aux_alien_x, aux_alien_y
    ret
dibujar_alien2_pro ENDP

dibujar_alien3_pro PROC NEAR
    mov aux_alien_x, ax
    mov aux_alien_y, cx
    DIBUJAR_ALIEN3 aux_alien_x, aux_alien_y
    ret
dibujar_alien3_pro ENDP

; _______________________________
; PROCEDIMIENTO PARA ACTUALIZAR TODOS LOS ALIENS
; _______________________________

actualizar_todos_aliens PROC
    push ax
    push bx
    push cx
    push dx
    push bp
    push di
    push si

    inc contador_delay_global
    mov ax, contador_delay_global
    cmp ax, delay_max
    jl actualizar_alien_done

    mov contador_delay_global, 0

    mov bp, 0
limpiar_alien_loop:
    cmp bp, 36
    jge limpiar_alien_done
    mov bx, bp
    shl bx, 1
    mov di, alien_x[bx]
    mov si, alien_y[bx]
    call limpiar_alien_generico
    inc bp
    jmp limpiar_alien_loop

limpiar_alien_done:
    mov bp, 0
    mov ax, direccion_fila
    cmp ax, 1
    je mover_alien_derecha

mover_alien_izquierda:
    cmp bp, 36
    jge verificar_alien_paredes
    mov bx, bp
    shl bx, 1
    sub alien_x[bx], 5
    inc bp
    jmp mover_alien_izquierda

mover_alien_derecha:
    cmp bp, 36
    jge verificar_alien_paredes
    mov bx, bp
    shl bx, 1
    add alien_x[bx], 5
    inc bp
    jmp mover_alien_derecha

verificar_alien_paredes:
    mov bp, 0
verificar_alien_loop:
    cmp bp, 36
    jge actualizar_alien_done
    mov bx, bp
    shl bx, 1
    cmp alien_vivo[bx], 0
    je verificar_alien_next
    cmp alien_x[bx], 290
    jg cambiar_direccion_izquierda
    cmp alien_x[bx], 15
    jl cambiar_direccion_derecha

verificar_alien_next:
    inc bp
    jmp verificar_alien_loop

cambiar_direccion_izquierda:
    mov direccion_fila, -1
    jmp bajar_alien_filas

cambiar_direccion_derecha:
    mov direccion_fila, 1

bajar_alien_filas:
    mov bp, 0
bajar_limpiar_loop:
    cmp bp, 36
    jge bajar_limpiar_done
    mov bx, bp
    shl bx, 1
    mov di, alien_x[bx]
    mov si, alien_y[bx]
    call limpiar_alien_generico
    inc bp
    jmp bajar_limpiar_loop

bajar_limpiar_done:
    mov bp, 0
bajar_y_loop:
    cmp bp, 36
    jge actualizar_alien_done
    mov bx, bp
    shl bx, 1
    add alien_y[bx], 10
    inc bp
    jmp bajar_y_loop

actualizar_alien_done:
    pop si
    pop di
    pop bp
    pop dx
    pop cx
    pop bx
    pop ax
    ret
actualizar_todos_aliens ENDP



; ________________________________________
; PROCEDIMIENTOS DE LIMPIEZA DE ALIENS
; ________________________________________

; FILA 1
limpiar_alien1_1 PROC
    mov di, alien1_1_x
    mov si, alien1_1_y
    call limpiar_alien_generico
    ret
limpiar_alien1_1 ENDP

limpiar_alien1_2 PROC
    mov di, alien1_2_x
    mov si, alien1_2_y
    call limpiar_alien_generico
    ret
limpiar_alien1_2 ENDP

limpiar_alien1_3 PROC
    mov di, alien1_3_x
    mov si, alien1_3_y
    call limpiar_alien_generico
    ret
limpiar_alien1_3 ENDP

limpiar_alien1_4 PROC
    mov di, alien1_4_x
    mov si, alien1_4_y
    call limpiar_alien_generico
    ret
limpiar_alien1_4 ENDP

limpiar_alien1_5 PROC
    mov di, alien1_5_x
    mov si, alien1_5_y
    call limpiar_alien_generico
    ret
limpiar_alien1_5 ENDP

limpiar_alien1_6 PROC
    mov di, alien1_6_x
    mov si, alien1_6_y
    call limpiar_alien_generico
    ret
limpiar_alien1_6 ENDP

limpiar_alien1_7 PROC
    mov di, alien1_7_x
    mov si, alien1_7_y
    call limpiar_alien_generico
    ret
limpiar_alien1_7 ENDP

limpiar_alien1_8 PROC
    mov di, alien1_8_x
    mov si, alien1_8_y
    call limpiar_alien_generico
    ret
limpiar_alien1_8 ENDP

limpiar_alien1_9 PROC
    mov di, alien1_9_x
    mov si, alien1_9_y
    call limpiar_alien_generico
    ret
limpiar_alien1_9 ENDP

; FILA 2
limpiar_alien2_1 PROC
    mov di, alien2_1_x
    mov si, alien2_1_y
    call limpiar_alien_generico
    ret
limpiar_alien2_1 ENDP

limpiar_alien2_2 PROC
    mov di, alien2_2_x
    mov si, alien2_2_y
    call limpiar_alien_generico
    ret
limpiar_alien2_2 ENDP

limpiar_alien2_3 PROC
    mov di, alien2_3_x
    mov si, alien2_3_y
    call limpiar_alien_generico
    ret
limpiar_alien2_3 ENDP

limpiar_alien2_4 PROC
    mov di, alien2_4_x
    mov si, alien2_4_y
    call limpiar_alien_generico
    ret
limpiar_alien2_4 ENDP

limpiar_alien2_5 PROC
    mov di, alien2_5_x
    mov si, alien2_5_y
    call limpiar_alien_generico
    ret
limpiar_alien2_5 ENDP

limpiar_alien2_6 PROC
    mov di, alien2_6_x
    mov si, alien2_6_y
    call limpiar_alien_generico
    ret
limpiar_alien2_6 ENDP

limpiar_alien2_7 PROC
    mov di, alien2_7_x
    mov si, alien2_7_y
    call limpiar_alien_generico
    ret
limpiar_alien2_7 ENDP

limpiar_alien2_8 PROC
    mov di, alien2_8_x
    mov si, alien2_8_y
    call limpiar_alien_generico
    ret
limpiar_alien2_8 ENDP

limpiar_alien2_9 PROC
    mov di, alien2_9_x
    mov si, alien2_9_y
    call limpiar_alien_generico
    ret
limpiar_alien2_9 ENDP

; FILA 3
limpiar_alien3_1 PROC
    mov di, alien3_1_x
    mov si, alien3_1_y
    call limpiar_alien_generico
    ret
limpiar_alien3_1 ENDP

limpiar_alien3_2 PROC
    mov di, alien3_2_x
    mov si, alien3_2_y
    call limpiar_alien_generico
    ret
limpiar_alien3_2 ENDP

limpiar_alien3_3 PROC
    mov di, alien3_3_x
    mov si, alien3_3_y
    call limpiar_alien_generico
    ret
limpiar_alien3_3 ENDP

limpiar_alien3_4 PROC
    mov di, alien3_4_x
    mov si, alien3_4_y
    call limpiar_alien_generico
    ret
limpiar_alien3_4 ENDP

limpiar_alien3_5 PROC
    mov di, alien3_5_x
    mov si, alien3_5_y
    call limpiar_alien_generico
    ret
limpiar_alien3_5 ENDP

limpiar_alien3_6 PROC
    mov di, alien3_6_x
    mov si, alien3_6_y
    call limpiar_alien_generico
    ret
limpiar_alien3_6 ENDP

limpiar_alien3_7 PROC
    mov di, alien3_7_x
    mov si, alien3_7_y
    call limpiar_alien_generico
    ret
limpiar_alien3_7 ENDP

limpiar_alien3_8 PROC
    mov di, alien3_8_x
    mov si, alien3_8_y
    call limpiar_alien_generico
    ret
limpiar_alien3_8 ENDP

limpiar_alien3_9 PROC
    mov di, alien3_9_x
    mov si, alien3_9_y
    call limpiar_alien_generico
    ret
limpiar_alien3_9 ENDP

; FILA 4
limpiar_alien4_1 PROC
    mov di, alien4_1_x
    mov si, alien4_1_y
    call limpiar_alien_generico
    ret
limpiar_alien4_1 ENDP

limpiar_alien4_2 PROC
    mov di, alien4_2_x
    mov si, alien4_2_y
    call limpiar_alien_generico
    ret
limpiar_alien4_2 ENDP

limpiar_alien4_3 PROC
    mov di, alien4_3_x
    mov si, alien4_3_y
    call limpiar_alien_generico
    ret
limpiar_alien4_3 ENDP

limpiar_alien4_4 PROC
    mov di, alien4_4_x
    mov si, alien4_4_y
    call limpiar_alien_generico
    ret
limpiar_alien4_4 ENDP

limpiar_alien4_5 PROC
    mov di, alien4_5_x
    mov si, alien4_5_y
    call limpiar_alien_generico
    ret
limpiar_alien4_5 ENDP

limpiar_alien4_6 PROC
    mov di, alien4_6_x
    mov si, alien4_6_y
    call limpiar_alien_generico
    ret
limpiar_alien4_6 ENDP

limpiar_alien4_7 PROC
    mov di, alien4_7_x
    mov si, alien4_7_y
    call limpiar_alien_generico
    ret
limpiar_alien4_7 ENDP

limpiar_alien4_8 PROC
    mov di, alien4_8_x
    mov si, alien4_8_y
    call limpiar_alien_generico
    ret
limpiar_alien4_8 ENDP

limpiar_alien4_9 PROC
    mov di, alien4_9_x
    mov si, alien4_9_y
    call limpiar_alien_generico
    ret
limpiar_alien4_9 ENDP

limpiar_alien_generico PROC

    mov aux_alien_x, di
    mov aux_alien_y, si
    LIMPIAR_ALIEN aux_alien_x, aux_alien_y
    ret
limpiar_alien_generico ENDP





