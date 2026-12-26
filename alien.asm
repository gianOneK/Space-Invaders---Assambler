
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
    ; FILA 1
    cmp alien1_1_vivo, 1
    jne d_alien1_2
    mov ax, alien1_1_x
    mov cx, alien1_1_y
    call dibujar_alien_pro
d_alien1_2:
    cmp alien1_2_vivo, 1
    jne d_alien1_3
    mov ax, alien1_2_x
    mov cx, alien1_2_y
    call dibujar_alien_pro
d_alien1_3:
    cmp alien1_3_vivo, 1
    jne d_alien1_4
    mov ax, alien1_3_x
    mov cx, alien1_3_y
    call dibujar_alien_pro
d_alien1_4:
    cmp alien1_4_vivo, 1
    jne d_alien1_5
    mov ax, alien1_4_x
    mov cx, alien1_4_y
    call dibujar_alien_pro
d_alien1_5:
    cmp alien1_5_vivo, 1
    jne d_alien1_6
    mov ax, alien1_5_x
    mov cx, alien1_5_y
    call dibujar_alien_pro
d_alien1_6:
    cmp alien1_6_vivo, 1
    jne d_alien1_7
    mov ax, alien1_6_x
    mov cx, alien1_6_y
    call dibujar_alien_pro
d_alien1_7:
    cmp alien1_7_vivo, 1
    jne d_alien1_8
    mov ax, alien1_7_x
    mov cx, alien1_7_y
    call dibujar_alien_pro
d_alien1_8:
    cmp alien1_8_vivo, 1
    jne d_alien1_9
    mov ax, alien1_8_x
    mov cx, alien1_8_y
    call dibujar_alien_pro
d_alien1_9:
    cmp alien1_9_vivo, 1
    jne d_alien2_1
    mov ax, alien1_9_x
    mov cx, alien1_9_y
    call dibujar_alien_pro
    
    ; FILA 2
d_alien2_1:
    cmp alien2_1_vivo, 1
    jne d_alien2_2
    mov ax, alien2_1_x
    mov cx, alien2_1_y
    call dibujar_alien2_pro
d_alien2_2:
    cmp alien2_2_vivo, 1
    jne d_alien2_3
    mov ax, alien2_2_x
    mov cx, alien2_2_y
    call dibujar_alien2_pro
d_alien2_3:
    cmp alien2_3_vivo, 1
    jne d_alien2_4
    mov ax, alien2_3_x
    mov cx, alien2_3_y
    call dibujar_alien2_pro
d_alien2_4:
    cmp alien2_4_vivo, 1
    jne d_alien2_5
    mov ax, alien2_4_x
    mov cx, alien2_4_y
    call dibujar_alien2_pro
d_alien2_5:
    cmp alien2_5_vivo, 1
    jne d_alien2_6
    mov ax, alien2_5_x
    mov cx, alien2_5_y
    call dibujar_alien2_pro
d_alien2_6:
    cmp alien2_6_vivo, 1
    jne d_alien2_7
    mov ax, alien2_6_x
    mov cx, alien2_6_y
    call dibujar_alien2_pro
d_alien2_7:
    cmp alien2_7_vivo, 1
    jne d_alien2_8
    mov ax, alien2_7_x
    mov cx, alien2_7_y
    call dibujar_alien2_pro
d_alien2_8:
    cmp alien2_8_vivo, 1
    jne d_alien2_9
    mov ax, alien2_8_x
    mov cx, alien2_8_y
    call dibujar_alien2_pro
d_alien2_9:
    cmp alien2_9_vivo, 1
    jne d_alien3_1
    mov ax, alien2_9_x
    mov cx, alien2_9_y
    call dibujar_alien2_pro
    
    ; FILA 3
d_alien3_1:
    cmp alien3_1_vivo, 1
    jne d_alien3_2
    mov ax, alien3_1_x
    mov cx, alien3_1_y
    call dibujar_alien3_pro
d_alien3_2:
    cmp alien3_2_vivo, 1
    jne d_alien3_3
    mov ax, alien3_2_x
    mov cx, alien3_2_y
    call dibujar_alien3_pro
d_alien3_3:
    cmp alien3_3_vivo, 1
    jne d_alien3_4
    mov ax, alien3_3_x
    mov cx, alien3_3_y
    call dibujar_alien3_pro
d_alien3_4:
    cmp alien3_4_vivo, 1
    jne d_alien3_5
    mov ax, alien3_4_x
    mov cx, alien3_4_y
    call dibujar_alien3_pro
d_alien3_5:
    cmp alien3_5_vivo, 1
    jne d_alien3_6
    mov ax, alien3_5_x
    mov cx, alien3_5_y
    call dibujar_alien3_pro
d_alien3_6:
    cmp alien3_6_vivo, 1
    jne d_alien3_7
    mov ax, alien3_6_x
    mov cx, alien3_6_y
    call dibujar_alien3_pro
d_alien3_7:
    cmp alien3_7_vivo, 1
    jne d_alien3_8
    mov ax, alien3_7_x
    mov cx, alien3_7_y
    call dibujar_alien3_pro
d_alien3_8:
    cmp alien3_8_vivo, 1
    jne d_alien3_9
    mov ax, alien3_8_x
    mov cx, alien3_8_y
    call dibujar_alien3_pro
d_alien3_9:
    cmp alien3_9_vivo, 1
    jne d_alien4_1
    mov ax, alien3_9_x
    mov cx, alien3_9_y
    call dibujar_alien3_pro
    
    ; FILA 4
d_alien4_1:
    cmp alien4_1_vivo, 1
    jne d_alien4_2
    mov ax, alien4_1_x
    mov cx, alien4_1_y
    call dibujar_alien3_pro
d_alien4_2:
    cmp alien4_2_vivo, 1
    jne d_alien4_3
    mov ax, alien4_2_x
    mov cx, alien4_2_y
    call dibujar_alien3_pro
d_alien4_3:
    cmp alien4_3_vivo, 1
    jne d_alien4_4
    mov ax, alien4_3_x
    mov cx, alien4_3_y
    call dibujar_alien3_pro
d_alien4_4:
    cmp alien4_4_vivo, 1
    jne d_alien4_5
    mov ax, alien4_4_x
    mov cx, alien4_4_y
    call dibujar_alien3_pro
d_alien4_5:
    cmp alien4_5_vivo, 1
    jne d_alien4_6
    mov ax, alien4_5_x
    mov cx, alien4_5_y
    call dibujar_alien3_pro
d_alien4_6:
    cmp alien4_6_vivo, 1
    jne d_alien4_7
    mov ax, alien4_6_x
    mov cx, alien4_6_y
    call dibujar_alien3_pro
d_alien4_7:
    cmp alien4_7_vivo, 1
    jne d_alien4_8
    mov ax, alien4_7_x
    mov cx, alien4_7_y
    call dibujar_alien3_pro
d_alien4_8:
    cmp alien4_8_vivo, 1
    jne d_alien4_9
    mov ax, alien4_8_x
    mov cx, alien4_8_y
    call dibujar_alien3_pro
d_alien4_9:
    cmp alien4_9_vivo, 1
    jne salida_dibujar_aliens
    mov ax, alien4_9_x
    mov cx, alien4_9_y
    call dibujar_alien3_pro
    
salida_dibujar_aliens:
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
   
    inc contador_delay_global
    mov ax, contador_delay_global
    cmp ax, delay_max
    jl no_mover_aliens  ; Si no es tiempo de mover, saltar todo
    
    ; Es tiempo de mover: resetear contador
    mov contador_delay_global, 0
    
    ; Limpiar todos los aliens antes de moverlos
    call limpiar_alien1_1
    call limpiar_alien1_2
    call limpiar_alien1_3
    call limpiar_alien1_4
    call limpiar_alien1_5
    call limpiar_alien1_6
    call limpiar_alien1_7
    call limpiar_alien1_8
    call limpiar_alien1_9
    
    call limpiar_alien2_1
    call limpiar_alien2_2
    call limpiar_alien2_3
    call limpiar_alien2_4
    call limpiar_alien2_5
    call limpiar_alien2_6
    call limpiar_alien2_7
    call limpiar_alien2_8
    call limpiar_alien2_9
    
    call limpiar_alien3_1
    call limpiar_alien3_2
    call limpiar_alien3_3
    call limpiar_alien3_4
    call limpiar_alien3_5
    call limpiar_alien3_6
    call limpiar_alien3_7
    call limpiar_alien3_8
    call limpiar_alien3_9
    
    call limpiar_alien4_1
    call limpiar_alien4_2
    call limpiar_alien4_3
    call limpiar_alien4_4
    call limpiar_alien4_5
    call limpiar_alien4_6
    call limpiar_alien4_7
    call limpiar_alien4_8
    call limpiar_alien4_9
    
    ; Mover los aliens según la dirección
    push ax
    mov ax, direccion_fila
    cmp ax, 1
    je mover_derecha_todos
    
    ; Mover a la IZQUIERDA
    mov ax, 5
    sub alien1_1_x, ax
    sub alien1_2_x, ax
    sub alien1_3_x, ax
    sub alien1_4_x, ax
    sub alien1_5_x, ax
    sub alien1_6_x, ax
    sub alien1_7_x, ax
    sub alien1_8_x, ax
    sub alien1_9_x, ax
    
    sub alien2_1_x, ax
    sub alien2_2_x, ax
    sub alien2_3_x, ax
    sub alien2_4_x, ax
    sub alien2_5_x, ax
    sub alien2_6_x, ax
    sub alien2_7_x, ax
    sub alien2_8_x, ax
    sub alien2_9_x, ax
    
    sub alien3_1_x, ax
    sub alien3_2_x, ax
    sub alien3_3_x, ax
    sub alien3_4_x, ax
    sub alien3_5_x, ax
    sub alien3_6_x, ax
    sub alien3_7_x, ax
    sub alien3_8_x, ax
    sub alien3_9_x, ax
    
    sub alien4_1_x, ax
    sub alien4_2_x, ax
    sub alien4_3_x, ax
    sub alien4_4_x, ax
    sub alien4_5_x, ax
    sub alien4_6_x, ax
    sub alien4_7_x, ax
    sub alien4_8_x, ax
    sub alien4_9_x, ax
    jmp verificar_paredes
    
mover_derecha_todos:

    ; Mover a la DERECHA
    mov ax, 5
    add alien1_1_x, ax
    add alien1_2_x, ax
    add alien1_3_x, ax
    add alien1_4_x, ax
    add alien1_5_x, ax
    add alien1_6_x, ax
    add alien1_7_x, ax
    add alien1_8_x, ax
    add alien1_9_x, ax
    
    add alien2_1_x, ax
    add alien2_2_x, ax
    add alien2_3_x, ax
    add alien2_4_x, ax
    add alien2_5_x, ax
    add alien2_6_x, ax
    add alien2_7_x, ax
    add alien2_8_x, ax
    add alien2_9_x, ax
    
    add alien3_1_x, ax
    add alien3_2_x, ax
    add alien3_3_x, ax
    add alien3_4_x, ax
    add alien3_5_x, ax
    add alien3_6_x, ax
    add alien3_7_x, ax
    add alien3_8_x, ax
    add alien3_9_x, ax
    
    add alien4_1_x, ax
    add alien4_2_x, ax
    add alien4_3_x, ax
    add alien4_4_x, ax
    add alien4_5_x, ax
    add alien4_6_x, ax
    add alien4_7_x, ax
    add alien4_8_x, ax
    add alien4_9_x, ax
    
verificar_paredes:
    pop ax
    
    ; FILA 1
    cmp alien1_1_vivo, 0
    je  saltar_a_alien1_2
    cmp alien1_1_x, 290
    jg cambiar_direc_izq
    cmp alien1_1_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_2:
    cmp alien1_2_vivo, 0
    je  saltar_a_alien1_3
    cmp alien1_2_x, 290
    jg cambiar_direc_izq
    cmp alien1_2_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_3:
    cmp alien1_3_vivo, 0
    je  saltar_a_alien1_4
    cmp alien1_3_x, 290
    jg cambiar_direc_izq
    cmp alien1_3_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_4:
    cmp alien1_4_vivo, 0
    je  saltar_a_alien1_5
    cmp alien1_4_x, 290
    jg cambiar_direc_izq
    cmp alien1_4_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_5:
    cmp alien1_5_vivo, 0
    je  saltar_a_alien1_6
    cmp alien1_5_x, 290
    jg cambiar_direc_izq
    cmp alien1_5_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_6:
    cmp alien1_6_vivo, 0
    je  saltar_a_alien1_7
    cmp alien1_6_x, 290
    jg cambiar_direc_izq
    cmp alien1_6_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_7:
    cmp alien1_7_vivo, 0
    je  saltar_a_alien1_8
    cmp alien1_7_x, 290
    jg cambiar_direc_izq
    cmp alien1_7_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_8:
    cmp alien1_8_vivo, 0
    je  saltar_a_alien1_9
    cmp alien1_8_x, 290
    jg cambiar_direc_izq
    cmp alien1_8_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien1_9:
    cmp alien1_9_vivo, 0
    je  saltar_a_alien2_1
    cmp alien1_9_x, 290
    jg cambiar_direc_izq
    cmp alien1_9_x, 15
    jl cambiar_direc_dere
    
    ; FILA 2
saltar_a_alien2_1:
    cmp alien2_1_vivo, 0
    je  saltar_a_alien2_2
    cmp alien2_1_x, 290
    jg cambiar_direc_izq
    cmp alien2_1_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_2:
    cmp alien2_2_vivo, 0
    je  saltar_a_alien2_3
    cmp alien2_2_x, 290
    jg cambiar_direc_izq
    cmp alien2_2_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_3:
    cmp alien2_3_vivo, 0
    je  saltar_a_alien2_4
    cmp alien2_3_x, 290
    jg cambiar_direc_izq
    cmp alien2_3_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_4:
    cmp alien2_4_vivo, 0
    je  saltar_a_alien2_5
    cmp alien2_4_x, 290
    jg cambiar_direc_izq
    cmp alien2_4_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_5:
    cmp alien2_5_vivo, 0
    je  saltar_a_alien2_6
    cmp alien2_5_x, 290
    jg cambiar_direc_izq
    cmp alien2_5_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_6:
    cmp alien2_6_vivo, 0
    je  saltar_a_alien2_7
    cmp alien2_6_x, 290
    jg cambiar_direc_izq
    cmp alien2_6_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_7:
    cmp alien2_7_vivo, 0
    je  saltar_a_alien2_8
    cmp alien2_7_x, 290
    jg cambiar_direc_izq
    cmp alien2_7_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_8:
    cmp alien2_8_vivo, 0
    je  saltar_a_alien2_9
    cmp alien2_8_x, 290
    jg cambiar_direc_izq
    cmp alien2_8_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien2_9:
    cmp alien2_9_vivo, 0
    je  saltar_a_alien3_1
    cmp alien2_9_x, 290
    jg cambiar_direc_izq
    cmp alien2_9_x, 15
    jl cambiar_direc_dere
    
    ; FILA 3
saltar_a_alien3_1:
    cmp alien3_1_vivo, 0
    je  saltar_a_alien3_2
    cmp alien3_1_x, 290
    jg cambiar_direc_izq
    cmp alien3_1_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_2:
    cmp alien3_2_vivo, 0
    je  saltar_a_alien3_3
    cmp alien3_2_x, 290
    jg cambiar_direc_izq
    cmp alien3_2_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_3:
    cmp alien3_3_vivo, 0
    je  saltar_a_alien3_4
    cmp alien3_3_x, 290
    jg cambiar_direc_izq
    cmp alien3_3_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_4:
    cmp alien3_4_vivo, 0
    je  saltar_a_alien3_5
    cmp alien3_4_x, 290
    jg cambiar_direc_izq
    cmp alien3_4_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_5:
    cmp alien3_5_vivo, 0
    je  saltar_a_alien3_6
    cmp alien3_5_x, 290
    jg cambiar_direc_izq
    cmp alien3_5_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_6:
    cmp alien3_6_vivo, 0
    je  saltar_a_alien3_7
    cmp alien3_6_x, 290
    jg cambiar_direc_izq
    cmp alien3_6_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_7:
    cmp alien3_7_vivo, 0
    je  saltar_a_alien3_8
    cmp alien3_7_x, 290
    jg cambiar_direc_izq
    cmp alien3_7_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_8:
    cmp alien3_8_vivo, 0
    je  saltar_a_alien3_9
    cmp alien3_8_x, 290
    jg cambiar_direc_izq
    cmp alien3_8_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien3_9:
    cmp alien3_9_vivo, 0
    je  saltar_a_alien4_1
    cmp alien3_9_x, 290
    jg cambiar_direc_izq
    cmp alien3_9_x, 15
    jl cambiar_direc_dere
    
    ; FILA 4
saltar_a_alien4_1:
    cmp alien4_1_vivo, 0
    je  saltar_a_alien4_2
    cmp alien4_1_x, 290
    jg cambiar_direc_izq
    cmp alien4_1_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_2:
    cmp alien4_2_vivo, 0
    je  saltar_a_alien4_3
    cmp alien4_2_x, 290
    jg cambiar_direc_izq
    cmp alien4_2_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_3:
    cmp alien4_3_vivo, 0
    je  saltar_a_alien4_4
    cmp alien4_3_x, 290
    jg cambiar_direc_izq
    cmp alien4_3_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_4:
    cmp alien4_4_vivo, 0
    je  saltar_a_alien4_5
    cmp alien4_4_x, 290
    jg cambiar_direc_izq
    cmp alien4_4_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_5:
    cmp alien4_5_vivo, 0
    je  saltar_a_alien4_6
    cmp alien4_5_x, 290
    jg cambiar_direc_izq
    cmp alien4_5_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_6:
    cmp alien4_6_vivo, 0
    je  saltar_a_alien4_7
    cmp alien4_6_x, 290
    jg cambiar_direc_izq
    cmp alien4_6_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_7:
    cmp alien4_7_vivo, 0
    je  saltar_a_alien4_8
    cmp alien4_7_x, 290
    jg cambiar_direc_izq
    cmp alien4_7_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_8:
    cmp alien4_8_vivo, 0
    je  saltar_a_alien4_9
    cmp alien4_8_x, 290
    jg cambiar_direc_izq
    cmp alien4_8_x, 15
    jl cambiar_direc_dere
    
saltar_a_alien4_9:
    cmp alien4_9_vivo, 0
    je  fin_actualizar
    cmp alien4_9_x, 290
    jg cambiar_direc_izq
    cmp alien4_9_x, 15
    jl cambiar_direc_dere
    jmp fin_actualizar
     
cambiar_direc_izq:
    mov direccion_fila, -1
    BAJAR_FILAS_MAC
    jmp fin_actualizar

cambiar_direc_dere:
    mov direccion_fila, 1
    BAJAR_FILAS_MAC
    jmp fin_actualizar

no_mover_aliens:
    ; Si no es tiempo de mover, solo salir
    
fin_actualizar:    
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





