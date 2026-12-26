;=============================================
;ARCHIVO PARA EL MANEJO DE NUMEROS EN PANTALLA
;=============================================
.data
    p_x dw ?
    p_y dw ?



DIGITOS_PUNTAJES MACRO puntaje_total
    push ax
    push bx
    push cx
    push dx

    mov ax, puntaje_total

    ; ---- Dígito 5 (unidades) ----
    xor dx, dx
    mov bx, 10
    div bx           ; AX = valor/10, DX = residuo
    mov digito_5, dl
    mov cx, ax       ; CX = valor sin la última cifra

    ; ---- Dígito 4 (decenas) ----
    xor dx, dx
    mov ax, cx
    mov bx, 10
    div bx
    mov digito_4, dl
    mov cx, ax

    ; ---- Dígito 3 (centenas) ----
    xor dx, dx
    mov ax, cx
    mov bx, 10
    div bx
    mov digito_3, dl
    mov cx, ax

    ; ---- Dígito 2 (miles) ----
    xor dx, dx
    mov ax, cx
    mov bx, 10
    div bx
    mov digito_2, dl
    mov cx, ax

    ; ---- Dígito 1 (decenas de mil) ----
    mov digito_1, cl   ; Lo que queda es un solo dígito

    pop dx
    pop cx
    pop bx
    pop ax

ENDM

LETRERO_punta MACRO  coor_x, coor_y

    DIBUJAR_P_PE coor_x, coor_y, 4, 6
    DIBUJAR_U_loco (coor_x+30), coor_y, 4, 6
    DIBUJAR_N_PE (coor_x+60), coor_y, 4, 6
    DIBUJAR_T_PE (coor_x+95), coor_y, 4, 6
    DIBUJAR_A_PE (coor_x+120), coor_y, 4, 6
    DIBUJAR_J_PE (coor_x+150), coor_y, 4, 6
    DIBUJAR_E_PE (coor_x+180), coor_y, 4, 6
   
 ENDM

DIBUJAR_PUNTAJE MACRO digito_1, digito_2, digito_3, digito_4, digito_5, coor_x, coor_y

   DIBUJA_DIGITO digito_1, (coor_x+40), (coor_y-1)
   DIBUJA_DIGITO digito_2, (coor_x+45), (coor_y-1)
   DIBUJA_DIGITO digito_3, (coor_x+50), (coor_y-1)
   DIBUJA_DIGITO digito_4, (coor_x+55), (coor_y-1)
   DIBUJA_DIGITO digito_5, (coor_x+60), (coor_y-1)
   DIBUJAR_P_PE coor_x, coor_y, 15, 1
   DIBUJAR_U_loco (coor_x+5), coor_y, 15, 1
    DIBUJAR_N_PE (coor_x+10), coor_y, 15, 1
    DIBUJAR_T_PE (coor_x+15), coor_y, 15, 1
    DIBUJAR_A_PE (coor_x+20), coor_y, 15, 1
    DIBUJAR_J_PE (coor_x+25), coor_y, 15, 1
    DIBUJAR_E_PE (coor_x+30), coor_y, 15, 1
   

    ; Dos puntos ":" (punto superior)
   mov cx, (coor_y+1)
   mov si, (coor_y+2)
   mov di, (coor_x+35)
   mov bx, (coor_x+36)
   mov al, 15
   call DibujarQuad
   
   ; Dos puntos ":" (punto inferior)
    mov cx, (coor_y+4)
   mov si, (coor_y+5)
   mov di, (coor_x+35)
   mov bx, (coor_x+36)
   mov al, 15
   call DibujarQuad

ENDM



DIBUJAR_CORAZON MACRO pos_x, pos_y, color, escala
    ; Fila 0 - Dos círculos superiores
    ; Círculo izquierdo superior
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 1
    mov si, escala
    mul si
    mov si, ax  
    add si, pos_y        
    ;x1
    mov ax, 1
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 2
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Círculo derecho superior
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 1
    mov si, escala
    mul si
    mov si, ax  
    add si, pos_y        
    ;x1
    mov ax, 3
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 4
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Fila 1 - Ancho completo
    ;y1
    mov ax, 1
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 2
    mov si, escala
    mul si
    mov si, ax  
    add si, pos_y        
    ;x1
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 5
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Fila 2 - Ancho completo
    ;y1
    mov ax, 2
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 3
    mov si, escala
    mul si
    mov si, ax  
    add si, pos_y        
    ;x1
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 5
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Fila 3 - Empieza a achicarse
    ;y1
    mov ax, 3
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 4
    mov si, escala
    mul si
    mov si, ax  
    add si, pos_y        
    ;x1
    mov ax, 1
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 4
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Fila 4 - Punta inferior
    ;y1
    mov ax, 4
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 5
    mov si, escala
    mul si
    mov si, ax  
    add si, pos_y        
    ;x1
    mov ax, 2
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

ENDM


DIBUJA_DIGITO MACRO digito, num_x, num_y
    LOCAL dibu_0, dibu_1, dibu_2, dibu_3, dibu_4, dibu_5
    LOCAL dibu_6, dibu_7, dibu_8, dibu_9, fin_dibuja
    push ax
    push bx
    
   mov bx, num_x
    mov p_x, bx
    mov bx, num_y
    mov p_y, bx


    mov al, digito
    mov bx, 0
    cmp al, 0
    je dibu_0
    cmp al, 1
    je dibu_1
    cmp al, 2
    je dibu_2
    cmp al, 3
    je dibu_3
    cmp al, 4
    je dibu_4
    cmp al, 5
    je dibu_5
    cmp al, 6
    je dibu_6
    cmp al, 7
    je dibu_7
    cmp al, 8
    je dibu_8
    cmp al, 9
    je dibu_9
    jmp fin_dibuja
    
dibu_0:
    call DIBUJAR_0 
    jmp fin_dibuja
dibu_1:
    call DIBUJAR_1 
    jmp fin_dibuja
dibu_2:
    call DIBUJAR_2 
    jmp fin_dibuja
dibu_3:
    call DIBUJAR_3 
    jmp fin_dibuja
dibu_4:
    call DIBUJAR_4 
    jmp fin_dibuja
dibu_5:
    call DIBUJAR_5 
    jmp fin_dibuja
dibu_6:
    call DIBUJAR_6 
    jmp fin_dibuja
dibu_7:
    call DIBUJAR_7 
    jmp fin_dibuja
dibu_8:
    call DIBUJAR_8 
    jmp fin_dibuja
dibu_9:
    call DIBUJAR_9 
    jmp fin_dibuja
    
fin_dibuja:
    pop bx
    pop ax
ENDM

.code
DIBUJAR_0 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh         ; Color blanco
    mov bh, 0
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_0 ENDP

; ============================================
; Macro: DIBUJAR_1
; Dibuja el número 1 (4x8 píxeles)
; ============================================
DIBUJAR_1 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0

    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_1 ENDP

DIBUJAR_2 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0
    
    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    add cx, 1
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    int 10h
    
    ; Fila 7 (base)
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_2 ENDP

DIBUJAR_3 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0

    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_3 ENDP

DIBUJAR_4 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0
    
    call LIMPIAR_PUNTAJE 
    
    ; Fila 1
    mov dx, p_y
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4 (línea media horizontal)
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    add cx, 3
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_4 ENDP

DIBUJAR_5 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0

    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_5 ENDP

DIBUJAR_6 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0

    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_6 ENDP

DIBUJAR_7 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0
    
    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    add cx, 3
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_7 ENDP

DIBUJAR_8 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0

    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4 (media)
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7 (inferior)
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_8 ENDP

DIBUJAR_9 PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 0Fh
    mov bh, 0

    call LIMPIAR_PUNTAJE 
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    pop dx
    pop cx
    pop ax
    ret
DIBUJAR_9 ENDP

LIMPIAR_PUNTAJE PROC NEAR
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, 00h
    mov bh, 0
    
    ; Fila 1 (superior)
    mov dx, p_y
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 2
    mov dx, p_y
    add dx, 1
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 3
    mov dx, p_y
    add dx, 2
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 4
    mov dx, p_y
    add dx, 3
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 5
    mov dx, p_y
    add dx, 4
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h
    
    ; Fila 6
    mov dx, p_y
    add dx, 5
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h

    ; Fila 7
    mov dx, p_y
    add dx, 6
    mov cx, p_x
    int 10h
    mov cx, p_x
    add cx, 1
    int 10h
    mov cx, p_x
    add cx, 2
    int 10h
    mov cx, p_x
    add cx, 3
    int 10h

    pop dx
    pop cx
    pop ax
    ret
LIMPIAR_PUNTAJE ENDP

