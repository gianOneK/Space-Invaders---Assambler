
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





.code

; ______________________________________________
; PROCEDIMIENTO PARA DIBUJAR TODOS LOS ALIENS
; _______________________________________________

; Entrada none; salida none; preserva AX/BX/CX/SI; clobbers DX/DI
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

; METODOS QUE LLAMAN LAS MACROS DE DIBUJO DE ALIENS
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

; Entrada none; salida aliens movidos; preserva AX/BX/CX/DX/BP/DI/SI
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



limpiar_alien_generico PROC

    mov aux_alien_x, di
    mov aux_alien_y, si
    LIMPIAR_ALIEN aux_alien_x, aux_alien_y
    ret
limpiar_alien_generico ENDP





