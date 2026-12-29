;====================================================
; ARCHIVO PARA LOGICA DE CREACION Y ACTUALIZACION 
;              DE LAS 3 NAVES
;====================================================
.data

  x1 dw ?
  y1 dw ?
  x2 dw ?
  y2 dw ?
  col db ?

MENU_DISENO MACRO 
    local leer_opcion, mover_derecha, mover_izquierda
    local nave1_sel, nave2_sel, nave3_sel
    local nave2_izq, nave3_izq, fin_menu, volver_menu
    local leer_color, mover_color_derecha, mover_color_izquierda
    local mover_color_abajo, mover_color_arriba, color_seleccionado
    local col_der_1, col_der_2, col_der_3, col_der_4, col_der_5
    local col_der_6, col_der_7, col_der_8, col_der_9
    local col_der_11, col_der_12, col_der_13, col_der_14, col_der_15
    local col_der_16, col_der_17, col_der_18, col_der_19
    local col_izq_2, col_izq_3, col_izq_4, col_izq_5, col_izq_6
    local col_izq_7, col_izq_8, col_izq_9, col_izq_10, col_izq_12
    local col_izq_13, col_izq_14, col_izq_15, col_izq_16, col_izq_17
    local col_izq_18, col_izq_19, col_izq_20
    local color_16, color_17, color_18, color_19, color_20
    local nav1_back, nav2_back, nav3_back, volver_naves

    mov ax, 0013h
    int 10h
   ; call Dibujar_Titulo_Diseno
    
    ; DIBUJAR_BORDE 10, 5, 310, 190, 15
    mov [y1], 5        
    mov [y2], 190      
    mov [x1], 10
    mov [x2], 310        
    mov [col], 15 
    call Dibujar_borde_proc
    
    ; DIBUJAR_BORDE 10, 5, 310, 30, 15
    mov [y1], 5        
    mov [y2], 30      
    mov [x1], 10
    mov [x2], 310        
    mov [col], 15 
    call Dibujar_borde_proc
    
    ; DIBUJAR_BORDE 10, 135, 310, 190, 15
    mov [y1], 135        
    mov [y2], 190      
    mov [x1], 10
    mov [x2], 310        
    mov [col], 15 
    call Dibujar_borde_proc

    ; Letras DISEÑO
    call Dibujar_frase_colores
    call DibujarNaves
    call Dibujar_colores
    call Dibujar_Titulo_Diseno
    
    ; SELECTOR INICIAL EN NAVE 1
    mov dx, 1
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 35
    mov [x2], 103        
    mov [col], 15 
    call Dibujar_borde_proc

leer_opcion:
    mov ah, 00h
    int 16h         
    
    ; ESC - Volver
    cmp al, 27
    je volver_menu
    
    ; Flecha DERECHA
    cmp ah, 4Dh
    je mover_derecha
    
    ; Flecha IZQUIERDA
    cmp ah, 4Bh
    je mover_izquierda
    
    ; ENTER - Seleccionar nave
    cmp al, 13
    je nave_seleccionada
    
    jmp leer_opcion

mover_derecha:
    cmp dx, 3
    je leer_opcion
    
    cmp dx, 1
    je nave1_sel
    cmp dx, 2
    je nave2_sel

nave1_sel:
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 35
    mov [x2], 103        
    mov [col], 0 
    call Dibujar_borde_proc
    
    mov dx, 2
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 123
    mov [x2], 191        
    mov [col], 15 
    call Dibujar_borde_proc
    jmp leer_opcion

nave2_sel:
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 123
    mov [x2], 191        
    mov [col], 0 
    call Dibujar_borde_proc
    
    mov dx, 3
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 213
    mov [x2], 281        
    mov [col], 15 
    call Dibujar_borde_proc
    jmp leer_opcion

mover_izquierda:
    cmp dx, 1
    je leer_opcion
    
    cmp dx, 2
    je nave2_izq
    cmp dx, 3
    je nave3_izq

nave2_izq:
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 123
    mov [x2], 191        
    mov [col], 0 
    call Dibujar_borde_proc
    
    mov dx, 1
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 35
    mov [x2], 103        
    mov [col], 15 
    call Dibujar_borde_proc
    jmp leer_opcion

nave3_izq:
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 213
    mov [x2], 281        
    mov [col], 0 
    call Dibujar_borde_proc
    
    mov dx, 2
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 123
    mov [x2], 191        
    mov [col], 15 
    call Dibujar_borde_proc
    jmp leer_opcion

nave_seleccionada:
    mov opcion_nave, dx
    
    ; Borrar bordes de naves
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 35
    mov [x2], 103        
    mov [col], 0 
    call Dibujar_borde_proc
    
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 123
    mov [x2], 191        
    mov [col], 0 
    call Dibujar_borde_proc
    
    mov [y1], 45        
    mov [y2], 125      
    mov [x1], 213
    mov [x2], 281        
    mov [col], 0 
    call Dibujar_borde_proc
    
    ; INICIAR SELECTOR DE COLOR
    mov dx, 1
    mov [y1], 151        
    mov [y2], 166      
    mov [x1], 44
    mov [x2], 59        
    mov [col], 15 
    call Dibujar_borde_proc

leer_color:
    mov ah, 00h
    int 16h

    
    ; ESC - Volver a seleccionar nave
    cmp al, 27
    je volver_naves
    
    ; Flecha DERECHA
    cmp ah, 4Dh
    je mover_color_derecha
    
    ; Flecha IZQUIERDA
    cmp ah, 4Bh
    je mover_color_izquierda
    

    
    ; ENTER
    cmp al, 13
    je color_seleccionado
    
    jmp leer_color

mover_color_derecha:
    cmp dl, 20
    je leer_color
    
    
    cmp dl, 1
    je col_der_1
    cmp dl, 2
    je col_der_2
    cmp dl, 3
    je col_der_3
    cmp dl, 4
    je col_der_4
    cmp dl, 5
    je col_der_5
    cmp dl, 6
    je col_der_6
    cmp dl, 7
    je col_der_7
    cmp dl, 8
    je col_der_8
    cmp dl, 9
    je col_der_9
    cmp dl, 10
    je col_der_10;;;;;;;;;;;;;;;;
    cmp dl, 11
    je col_der_11
    cmp dl, 12
    je col_der_12
    cmp dl, 13
    je col_der_13
    cmp dl, 14
    je col_der_14
    cmp dl, 15
    je col_der_15
    cmp dl, 16
    je col_der_16
    cmp dl, 17
    je col_der_17
    cmp dl, 18
    je col_der_18
    cmp dl, 19
    je col_der_19

col_der_1:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 44
    mov [x2], 59
    mov [col], 0
    call Dibujar_borde_proc

    mov dl, 2
    mov [y1], 151
    mov [y2], 166
    mov [x1], 65
    mov [x2], 80
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_2:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 65
    mov [x2], 80
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 3
    mov [y1], 151
    mov [y2], 166
    mov [x1], 86
    mov [x2], 101
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_3:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 86
    mov [x2], 101
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 4
    mov [y1], 151
    mov [y2], 166
    mov [x1], 107
    mov [x2], 122
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_4:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 107
    mov [x2], 122
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 5
    mov [y1], 151
    mov [y2], 166
    mov [x1], 128
    mov [x2], 143
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_5:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 128
    mov [x2], 143
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 6
    mov [y1], 151
    mov [y2], 166
    mov [x1], 149
    mov [x2], 164
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_6:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 149
    mov [x2], 164
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 7
    mov [y1], 151
    mov [y2], 166
    mov [x1], 170
    mov [x2], 185
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_7:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 170
    mov [x2], 185
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 8
    mov [y1], 151
    mov [y2], 166
    mov [x1], 191
    mov [x2], 206
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_8:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 191
    mov [x2], 206
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 9
    mov [y1], 151
    mov [y2], 166
    mov [x1], 212
    mov [x2], 227
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_9:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 212
    mov [x2], 227
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 10
    mov [y1], 151
    mov [y2], 166
    mov [x1], 233
    mov [x2], 248
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_10:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 233
    mov [x2], 248
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 11
    mov [y1], 172
    mov [y2], 187
    mov [x1], 44
    mov [x2], 59
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color 

col_der_11:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 44
    mov [x2], 59
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 12
    mov [y1], 172
    mov [y2], 187
    mov [x1], 65
    mov [x2], 80
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_12:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 65
    mov [x2], 80
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 13
    mov [y1], 172
    mov [y2], 187
    mov [x1], 86
    mov [x2], 101
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_13:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 86
    mov [x2], 101
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 14
    mov [y1], 172
    mov [y2], 187
    mov [x1], 107
    mov [x2], 122
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_14:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 107
    mov [x2], 122
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 15
    mov [y1], 172
    mov [y2], 187
    mov [x1], 128
    mov [x2], 143
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_15:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 128
    mov [x2], 143
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 16
    mov [y1], 172
    mov [y2], 187
    mov [x1], 149
    mov [x2], 164
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_16:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 149
    mov [x2], 164
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 17
    mov [y1], 172
    mov [y2], 187
    mov [x1], 170
    mov [x2], 185
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_17:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 170
    mov [x2], 185
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 18
    mov [y1], 172
    mov [y2], 187
    mov [x1], 191
    mov [x2], 206
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_18:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 191
    mov [x2], 206
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 19
    mov [y1], 172
    mov [y2], 187
    mov [x1], 212
    mov [x2], 227
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_der_19:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 212
    mov [x2], 227
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 20
    mov [y1], 172
    mov [y2], 187
    mov [x1], 233
    mov [x2], 248
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

mover_color_izquierda:
    cmp dl, 1
    je leer_color
   
    cmp dl, 2
    je col_izq_2
    cmp dl, 3
    je col_izq_3
    cmp dl, 4
    je col_izq_4
    cmp dl, 5
    je col_izq_5
    cmp dl, 6
    je col_izq_6
    cmp dl, 7
    je col_izq_7
    cmp dl, 8
    je col_izq_8
    cmp dl, 9
    je col_izq_9
    cmp dl, 10
    je col_izq_10
    cmp dl, 11
    je col_izq_11;;;;;;;
    cmp dl, 12
    je col_izq_12
    cmp dl, 13
    je col_izq_13
    cmp dl, 14
    je col_izq_14
    cmp dl, 15
    je col_izq_15
    cmp dl, 16
    je col_izq_16
    cmp dl, 17
    je col_izq_17
    cmp dl, 18
    je col_izq_18
    cmp dl, 19
    je col_izq_19
    cmp dl, 20
    je col_izq_20

col_izq_2:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 65
    mov [x2], 80
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 1
    mov [y1], 151
    mov [y2], 166
    mov [x1], 44
    mov [x2], 59
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_3:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 86
    mov [x2], 101
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 2
    mov [y1], 151
    mov [y2], 166
    mov [x1], 65
    mov [x2], 80
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_4:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 107
    mov [x2], 122
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 3
    mov [y1], 151
    mov [y2], 166
    mov [x1], 86
    mov [x2], 101
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_5:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 128
    mov [x2], 143
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 4
    mov [y1], 151
    mov [y2], 166
    mov [x1], 107
    mov [x2], 122
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_6:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 149
    mov [x2], 164
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 5
    mov [y1], 151
    mov [y2], 166
    mov [x1], 128
    mov [x2], 143
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_7:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 170
    mov [x2], 185
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 6
    mov [y1], 151
    mov [y2], 166
    mov [x1], 149
    mov [x2], 164
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_8:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 191
    mov [x2], 206
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 7
    mov [y1], 151
    mov [y2], 166
    mov [x1], 170
    mov [x2], 185
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_9:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 212
    mov [x2], 227
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 8
    mov [y1], 151
    mov [y2], 166
    mov [x1], 191
    mov [x2], 206
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_10:
    mov [y1], 151
    mov [y2], 166
    mov [x1], 233
    mov [x2], 248
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 9
    mov [y1], 151
    mov [y2], 166
    mov [x1], 212
    mov [x2], 227
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_11:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 44
    mov [x2], 59
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 10
    mov [y1], 151
    mov [y2], 166
    mov [x1], 233
    mov [x2], 248
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_12:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 65
    mov [x2], 80
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 11
    mov [y1], 172
    mov [y2], 187
    mov [x1], 44
    mov [x2], 59
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_13:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 86
    mov [x2], 101
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 12
    mov [y1], 172
    mov [y2], 187
    mov [x1], 65
    mov [x2], 80
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_14:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 107
    mov [x2], 122
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 13
    mov [y1], 172
    mov [y2], 187
    mov [x1], 86
    mov [x2], 101
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_15:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 128
    mov [x2], 143
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 14
    mov [y1], 172
    mov [y2], 187
    mov [x1], 107
    mov [x2], 122
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_16:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 149
    mov [x2], 164
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 15
    mov [y1], 172
    mov [y2], 187
    mov [x1], 128
    mov [x2], 143
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_17:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 170
    mov [x2], 185
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 16
    mov [y1], 172
    mov [y2], 187
    mov [x1], 149
    mov [x2], 164
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_18:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 191
    mov [x2], 206
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 17
    mov [y1], 172
    mov [y2], 187
    mov [x1], 170
    mov [x2], 185
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_19:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 212
    mov [x2], 227
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 18
    mov [y1], 172
    mov [y2], 187
    mov [x1], 191
    mov [x2], 206
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color

col_izq_20:
    mov [y1], 172
    mov [y2], 187
    mov [x1], 233
    mov [x2], 248
    mov [col], 0
    call Dibujar_borde_proc
    mov dl, 19
    mov [y1], 172
    mov [y2], 187
    mov [x1], 212
    mov [x2], 227
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_color



color_seleccionado:
    ; dl contiene el color seleccionado (1-20)
    cmp dl, 16
    je color_16
    cmp dl, 17
    je color_17
    cmp dl, 18
    je color_18
    cmp dl, 19
    je color_19
    cmp dl, 20
    je color_20

    mov color_nave, dl
    jmp fin_menu

color_16:
    mov color_nave, 160
    jmp fin_menu

color_17:
    mov color_nave, 32
    jmp fin_menu

color_18:
    mov color_nave, 64
    jmp fin_menu

color_19:
    mov color_nave, 128
    jmp fin_menu

color_20:
    mov color_nave, 200
    jmp fin_menu

volver_naves:
    ; Volver a seleccionar nave
    mov [y1], 151
    mov [y2], 166
    mov [x1], 44
    mov [x2], 59
    mov [col], 0
    call Dibujar_borde_proc

    mov dx, opcion_nave
    
    cmp dx, 1
    je nav1_back
    cmp dx, 2
    je nav2_back
    cmp dx, 3
    je nav3_back

nav1_back:
    mov [y1], 45
    mov [y2], 125
    mov [x1], 35
    mov [x2], 103
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_opcion

nav2_back:
    mov [y1], 45
    mov [y2], 125
    mov [x1], 123
    mov [x2], 191
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_opcion

nav3_back:
    mov [y1], 45
    mov [y2], 125
    mov [x1], 213
    mov [x2], 281
    mov [col], 15
    call Dibujar_borde_proc
    jmp leer_opcion

volver_menu:
    jmp fin_menu

fin_menu:

ENDM





DIBUJAR_NAV_PROC MACRO punt_x, punt_y, color, escala
    mov ax, 13
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 16
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 6
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 9
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
    mov [y2], SI        
    mov [x1], di    
    mov [x2], bx        
    mov al, color
mov [col], al  
    call DibujarCuadrito
   
   
   ;===== COLUMNA 1 =====
    ; (0, 11*escala) - (1*escala, 18*escala)
    mov ax, 11
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 18
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 0
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 1
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ;===== COLUMNA 2 =====
    ; (2*escala, 11*escala) - (3*escala, 16*escala)
    mov ax, 11
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 16
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 2
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 3
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ;===== CAÑONES =====
    ; (1*escala, 10*escala) - (2*escala, 12*escala)
    mov ax, 10
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 12
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 1
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 2
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ; Cañón derecho: (13*escala, 10*escala) - (14*escala, 12*escala)
    mov ax, 10
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 12
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 13
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 14
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ;===== FILA 15 =====
    ; (3*escala, 15*escala) - (5*escala, 16*escala)
    mov ax, 15
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 16
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 3
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 5
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ; Derecho: (10*escala, 15*escala) - (12*escala, 16*escala)
    mov ax, 15
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 16
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 10
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 12
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ;===== BLOQUES LATERALES =====
    ; (4*escala, 12*escala) - (5*escala, 15*escala)
    mov ax, 12
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 15
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 4
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 5
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ; (10*escala, 12*escala) - (11*escala, 15*escala)
    mov ax, 12
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 15
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 10
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 11
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ;===== CENTRO SUPERIOR =====
    ; (5*escala, 5*escala) - (6*escala, 13*escala)
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 13
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 5
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 6
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ; (9*escala, 5*escala) - (10*escala, 13*escala)
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 13
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 9
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 10
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ;===== PICO SUPERIOR =====
    ; (6*escala, 1*escala) - (7*escala, 6*escala)
    mov ax, 1
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 6
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 6
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 7
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ; (8*escala, 1*escala) - (9*escala, 6*escala)
    mov ax, 1
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 6
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 8
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 9
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito
    
    ;===== PUNTA =====
    ; (7*escala, 0) - (8*escala, 2*escala)
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, punt_y
    
    mov ax, 2
    mov si, escala
    mul si
    mov si, ax
    add si, punt_y
    
    mov ax, 7
    mov di, escala
    mul di
    mov di, ax
    add di, punt_x
    
    mov ax, 8
    mov bx, escala
    mul bx
    mov bx, ax
    add bx, punt_x
    
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito

  ;Columna 60


       ;y1
  mov ax, 11
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 18
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 14
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 15
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x 
  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito ; x1, y1, x2, y2




  ;Piso
     ;y1
  mov ax, 11
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 16
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 12
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 13
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x 
  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito ; x1, y1, x2, y2


  ;Piso
     ;y1
  mov ax, 17
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 18
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 1
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 14
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x 
    mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito ; x1, y1, x2, y2

ENDM



DIBUJAR_NAV_2 MACRO punt_x, punt_y, color, escala

  push ax
  push bx
  push cx
  push dx
  push si

  ;-----------------------------------------
  ;  COLUMNA IZQUIERDA
  ;-----------------------------------------
  ;y1
  mov ax, 5
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 14
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 0
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 1
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
mov [col], al  
  call DibujarCuadrito ; x1, y1, x2, y2

 
;y1
  mov ax, 14
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 17
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 1
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 3
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x    
     

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2


   ;y1
  mov ax, 4
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 5
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 1
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 3
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x   

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2


 ;y1
  mov ax, 5
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 8
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 3
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 4
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x        

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2

 ;y1
  mov ax, 11
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 14
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 3
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 4
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2   

  ;y1
  mov ax, 7
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 12
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 4
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 5
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2  

     ;y1
  mov ax, 4
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 8
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 5
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2

  ;y1
  mov ax, 11
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 15
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 5
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2


   ;y1
  mov ax, 2
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 5
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 7
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2

 ;-----------------------------------------
  ;  COLUMNA DERECHA
  ;-----------------------------------------
  ;y1
  mov ax, 5
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 14
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 14
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 15
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2
;y1
  mov ax, 14
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 17
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 12
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 14
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
  mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2

    ;y1
  mov ax, 4
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 5
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 12
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 14
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
  mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2

;y1
  mov ax, 5
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 8
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 11
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 12
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x    


  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
  mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2

 ;y1
  mov ax, 11
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 14
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 11
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 12
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
   mov al, color
  mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2   

 ;y1
  mov ax, 7
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 12
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 10
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 11
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2 

   ;y1
  mov ax, 4
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 8
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 10
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2

  ;y1
  mov ax, 11
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 15
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 10
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2
 ;y1
  mov ax, 2
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 5
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 8
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2


  ;y1
  mov ax, 0
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 3
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 7
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 8
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2


  ;y1
  mov ax, 6
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 12
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 7
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 8
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2


   ;y1
  mov ax, 14
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 16
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2
  
   ;y1
  mov ax, 16
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 18
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 7
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 8
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito ; x1, y1, x2, y2


  pop si
  pop dx
  pop cx
  pop bx
  pop ax

ENDM


DIBUJAR_NAV_3 MACRO punt_x, punt_y, color, escala

  push ax
  push bx
  push cx
  push dx
  push si

  ;-----------------------------------------
  ;  COLUMNA IZQUIERDA
  ;-----------------------------------------
 ;y1
 mov ax, 14
 mov cx, escala
 mul cx
 mov cx, ax
 add cx, punt_y
 mov [y1], cx       

 ;y2
 mov ax, 16
 mov bx, escala
 mul bx
 mov si, ax
 add si, punt_y
 mov [y2], si       

 ;x1
 mov ax, 0
 mov bx, escala
 mul bx
 mov di, ax
 add di, punt_x
 mov [x1], di       

 ;x2
 mov ax, 2
 mov bx, escala
 mul bx
 mov bx, ax
 add bx, punt_x
 mov [x2], bx       

mov al, color
mov [col], al     
  call DibujarCuadrito

 
;y1
  mov ax, 13
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 14
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 1
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 3
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito


  ;y1
  mov ax, 12
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 13
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 2
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 4
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito


;y1
  mov ax, 10
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 12
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 3
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 4
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito


  ;y1
  mov ax, 8
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 11
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 4
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 5
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito
 ;y1
  mov ax, 4
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 9
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 5
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito

  ;y1
  mov ax, 2
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 5
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 7
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito
     ;y1::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::.
  mov ax, 1
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 3
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 7
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 8
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       
 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito

  ;y1
  mov ax,2
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 5
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 8
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       
 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito


   ;y1
  mov ax, 4
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 9
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 10
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito

 ;-----------------------------------------
  ;  COLUMNA DERECHA
  ;-----------------------------------------
  ;y1
  mov ax, 8
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 11
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 10
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 11
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
 mov al, color
mov [col], al   
  call DibujarCuadrito
  ;y1
  mov ax, 10
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 12
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 11
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 12
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito

    ;y1
  mov ax, 12
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 13
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 11
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 13
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito

;y1
  mov ax, 13
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 14
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 12
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 14
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x    


  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
 mov al, color
  mov [col], al     
  call DibujarCuadrito

 ;y1
  mov ax, 14
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y  
  mov [y1], cx        
  ;y2
  mov ax, 16
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y   
  mov [y2], SI        
  ;x1
  mov ax, 13
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x 
  mov [x1], di    
  ;x2
  mov ax, 15
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x  
  mov [x2], bx        

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito

 ;y1
  mov ax, 15
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 16
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 2
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito

   ;y1
  mov ax, 15
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 16
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 13
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
mov al, color
mov [col], al   
  call DibujarCuadrito 

  ;y1
  mov ax, 16
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 17
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 5
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 10
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

 mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
 mov al, color
 mov [col], al   
  call DibujarCuadrito
 ;y1
  mov ax, 17
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y          
  ;y2
  mov ax, 18
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y        
  ;x1
  mov ax, 7
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  ;x2
  mov ax, 8
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x       

   mov x2, bx      

  mov [y1], cx        
  mov [y2], SI        
  mov [x1], di    
  mov [x2], bx        
  mov al, color
  mov [col], al   
  call DibujarCuadrito


  ;y1
  mov ax, 10
  mov cx, escala
  mul cx
  mov cx, ax
  add cx, punt_y 
  mov [y1], cx         
  ;y2
  mov ax, 14
  mov bx, escala
  mul bx
  mov SI, ax  
  add SI, punt_y    
  mov [y2], SI    
  ;x1
  mov ax, 6
  mov bx, escala      
  mul bx         
  mov di, ax  
  add di, punt_x  
  mov [x1], di
  ;x2
  mov ax, 9
  mov bx, escala      
  mul bx         
  mov bx, ax  
  add bx, punt_x 
  mov [x2], bx   

 mov al, color
 mov [col], al 
 call DibujarCuadrito



  pop si
  pop dx
  pop cx
  pop bx
  pop ax

ENDM


.code
; ________________________________________
; PROCEDIMIENTOS DEL JUGADOR
; ________________________________________

dibujar_jugador PROC   
cmp opcion_nave, 1
je dibujar_nave1
cmp opcion_nave, 2
je dibujar_nave2
cmp opcion_nave, 3
je dibujar_nave3
jmp dibuja_jug_done

dibujar_nave1:
  
    DIBUJAR_NAV_PROC jugador_x, jugador_y, color_nave, 1
    jmp dibuja_jug_done

dibujar_nave2:
    DIBUJAR_NAV_2 jugador_x, jugador_y, color_nave, 1
    jmp dibuja_jug_done

dibujar_nave3:
    DIBUJAR_NAV_3 jugador_x, jugador_y, color_nave, 1
    jmp dibuja_jug_done
dibuja_jug_done:

    ret
dibujar_jugador ENDP

limpiar_jugador PROC
    push ax
    push cx
    push dx
    push si
    push di
    
    mov ah, 0Ch
    mov al, 00h
    mov bh, 0
    
    mov cx, jugador_x
    mov dx, jugador_y
    mov si, 0
    
limpia_jug_y:
    cmp si, jugador_size
    jge limpia_jug_done
    
    mov di, 0
    
limpia_jug_x:
    cmp di, jugador_size
    jge limpia_jug_siguiente_y
    
    int 10h
    inc cx
    inc di
    jmp limpia_jug_x
    
limpia_jug_siguiente_y:
    mov cx, jugador_x
    inc dx
    inc si
    jmp limpia_jug_y
    
limpia_jug_done:
    pop di
    pop si
    pop dx
    pop cx
    pop ax
    ret
limpiar_jugador ENDP


DibujarCuadrito PROC NEAR
  DIBUJAR_CUADRILATERO [x1], [y1], [x2], [y2], col ; x1, y1, x2, y2
    ret
DibujarCuadrito ENDP

DibujarNaves PROC NEAR
    ;DIBUJAR NAVES: X, Y, COLOR, ESCAL
    DIBUJAR_NAV_PROC 40, 50, 15, 4
    DIBUJAR_NAV_2 128, 50, 15, 4
    DIBUJAR_NAV_3 218, 50, 15, 4
    ret
DibujarNaves ENDP

Dibujar_colores PROC NEAR
    
    ;Fil 1, Col 1 - X: 45-58
    mov [y1], 152        
    mov [y2], 165        
    mov [x1], 45   
    mov [x2], 58        
    mov [col], 1  
    call DibujarCuadrito

    ;Fil 1, Col 2 - X: 66-79
    mov [y1], 152        
    mov [y2], 165        
    mov [x1], 66  
    mov [x2], 79        
    mov [col], 2  
    call DibujarCuadrito

    ;Fil 1, Col 3 - X: 87-100
    mov [y1], 152        
    mov [y2], 165        
    mov [x1], 87  
    mov [x2], 100        
    mov [col], 3 
    call DibujarCuadrito

    ;Fil 1, Col 4 - X: 108-121
    mov [y1], 152        
    mov [y2], 165       
    mov [x1], 108  
    mov [x2], 121        
    mov [col], 4 
    call DibujarCuadrito

    ;Fil 1, Col 5 - X: 129-142
    mov [y1], 152        
    mov [y2], 165       
    mov [x1], 129
    mov [x2], 142        
    mov [col], 5 
    call DibujarCuadrito

    ;Fil 1, Col 6 - X: 150-163
    mov [y1], 152        
    mov [y2], 165       
    mov [x1], 150
    mov [x2], 163        
    mov [col], 6 
    call DibujarCuadrito

    ;Fil 1, Col 7 - X: 171-184
    mov [y1], 152        
    mov [y2], 165       
    mov [x1], 171
    mov [x2], 184        
    mov [col], 7 
    call DibujarCuadrito

    ;Fil 1, Col 8 - X: 192-205
    mov [y1], 152        
    mov [y2], 165       
    mov [x1], 192
    mov [x2], 205        
    mov [col], 8 
    call DibujarCuadrito

    ;Fil 1, Col 9 - X: 213-226
    mov [y1], 152        
    mov [y2], 165       
    mov [x1], 213
    mov [x2], 226        
    mov [col], 9 
    call DibujarCuadrito

    ;Fil 1, Col 10 - X: 234-247
    mov [y1], 152        
    mov [y2], 165       
    mov [x1], 234
    mov [x2], 247        
    mov [col], 10 
    call DibujarCuadrito

        ;Fil 2, Col 1 - X: 45-58, Y: 160-173
    mov [y1], 173        
    mov [y2], 186        
    mov [x1], 45   
    mov [x2], 58        
    mov [col], 11  
    call DibujarCuadrito

    ;Fil 2, Col 2 - X: 66-79
     mov [y1], 173        
    mov [y2], 186       
    mov [x1], 66  
    mov [x2], 79        
    mov [col], 12  
    call DibujarCuadrito

    ;Fil 2, Col 3 - X: 87-100
     mov [y1], 173        
    mov [y2], 186       
    mov [x1], 87  
    mov [x2], 100        
    mov [col], 13 
    call DibujarCuadrito

    ;Fil 2, Col 4 - X: 108-121
     mov [y1], 173        
    mov [y2], 186      
    mov [x1], 108  
    mov [x2], 121        
    mov [col], 14 
    call DibujarCuadrito

    ;Fil 2, Col 5 - X: 129-142
     mov [y1], 173        
    mov [y2], 186      
    mov [x1], 129
    mov [x2], 142        
    mov [col], 15 
    call DibujarCuadrito

    ;Fil 2, Col 6 - X: 150-163
     mov [y1], 173        
    mov [y2], 186      
    mov [x1], 150
    mov [x2], 163        
    mov [col], 160 
    call DibujarCuadrito

    ;Fil 2, Col 7 - X: 171-184
     mov [y1], 173        
    mov [y2], 186      
    mov [x1], 171
    mov [x2], 184        
    mov [col], 32 
    call DibujarCuadrito

    ;Fil 2, Col 8 - X: 192-205
     mov [y1], 173        
    mov [y2], 186      
    mov [x1], 192
    mov [x2], 205        
    mov [col], 64
    call DibujarCuadrito

    ;Fil 2, Col 9 - X: 213-226
     mov [y1], 173        
    mov [y2], 186      
    mov [x1], 213
    mov [x2], 226        
    mov [col], 128
    call DibujarCuadrito

    ;Fil 2, Col 10 - X: 234-247
    mov [y1], 173        
    mov [y2], 186      
    mov [x1], 234
    mov [x2], 247        
    mov [col], 200 
    call DibujarCuadrito
    
    ret
Dibujar_colores ENDP


 Dibujar_borde_proc PROC NEAR
   DIBUJAR_BORDE [x1], [y1], [x2], [y2], col
   ret
 Dibujar_borde_proc ENDP


Dibujar_frase_colores PROC NEAR
   ; DIBUJAR_S_PE 20, 140, 15, 1
    ;DIBUJAR_E_PE 25, 140, 15, 1
 
    ret
Dibujar_frase_colores ENDP

Dibujar_Titulo_Diseno PROC NEAR

    DIBUJAR_D_PE (130), 12, 15, 2
    DIBUJAR_I_PE (140), 12, 15,2
    DIBUJAR_S_PE (150), 12, 15, 2
    DIBUJAR_E_PE (160), 12, 15, 2
    DIBUJAR_Ne_PE (170), 12, 15,2
    DIBUJAR_O_PE (180), 12, 15,2
    ret
Dibujar_Titulo_Diseno ENDP

