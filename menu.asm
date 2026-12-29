
.data
    x_au  dw 0
    y_au dw 0



; ==========================================
; MACRO: DIBUJAR BORDE DE RECTÁNGULO
; ==========================================
DIBUJAR_BORDE MACRO x1, y1, x2, y2, color
    LOCAL linea_superior, linea_inferior, loop_linea_inf, linea_izq
    LOCAL loop_linea_izq, linea_der, loop_linea_der, fin_borde
    
    push ax
    push cx
    push dx
    
    mov ah, 0Ch
    mov al, color
    mov bh, 0
    
    ; Línea superior (Y = y1, X desde x1 hasta x2)
    mov dx, y1
    mov cx, x1
linea_superior:
    cmp cx, x2
    jge linea_inferior
    int 10h
    inc cx
    jmp linea_superior
    
    ; Línea inferior (Y = y2, X desde x1 hasta x2)
linea_inferior:
    mov dx, y2
    mov cx, x1
loop_linea_inf:
    cmp cx, x2
    jge linea_izq
    int 10h
    inc cx
    jmp loop_linea_inf
    
    ; Línea izquierda (X = x1, Y desde y1 hasta y2)
linea_izq:
    mov cx, x1
    mov dx, y1
loop_linea_izq:
    cmp dx, y2
    jge linea_der
    int 10h
    inc dx
    jmp loop_linea_izq
    
    ; Línea derecha (X = x2, Y desde y1 hasta y2)
linea_der:
    mov cx, x2
    mov dx, y1
loop_linea_der:
    cmp dx, y2
    jge fin_borde
    int 10h
    inc dx
    jmp loop_linea_der
    
fin_borde:
    pop dx
    pop cx
    pop ax
ENDM

DIBUJAR_CUADRILATERO MACRO x1, y1, x2, y2, color
    LOCAL loop_y, loop_x, next_y, end, next_x

    push ax
    push bx
    push cx
    push dx

    mov ah, 0Ch
    mov al, color
    mov bh, 0

    mov dx, y1

loop_y:
    cmp dx, y2
    jge end

    mov cx, x1

loop_x:
    cmp cx, x2
    jge next_y

    ; Validación
    cmp cx, 319
    ja next_x
    cmp dx, 199
    ja next_x

    int 10h

next_x:
    inc cx
    jmp loop_x

next_y:
    inc dx
    jmp loop_y

end:
    pop dx
    pop cx
    pop bx
    pop ax
ENDM


DIBUJAR_L MACRO pos_x, pos_y, color, escala

; Columna Vertical 1
; y1 
mov ax, 0
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 
mov ax, 6
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 
mov ax, 0
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 
mov ax, 1
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; Piso

; y1
mov ax, 5
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 
mov ax, 6
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 
mov ax, 0
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2
mov ax, 4
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad

ENDM


DIBUJAR_M MACRO pos_x, pos_y, color, escala

; Columna Izquierda 

; y1 
mov ax, 0
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 
mov ax, 6
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 
mov ax, 0
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 
mov ax, 1
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad



; Pico izquierdo 

; y1
mov ax, 1
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 
mov ax, 2
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 
mov ax, 1
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 
mov ax, 2
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad



; Pico central (x=2, y=0-1)

; y1 
mov ax, 2
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 
mov ax, 3
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 
mov ax, 2
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 
mov ax, 3
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; Pico derecho 

; y1 
mov ax, 1
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 
mov ax, 2
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1
mov ax, 3
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 
mov ax, 4
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad



; Columna Derecha 

; y1 
mov ax, 0
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 
mov ax, 6
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1
mov ax, 4
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 
mov ax, 5
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad

ENDM

DIBUJAR_S MACRO pos_x, pos_y, color, escala

; Fila 1: 
; y1 
mov ax, 0
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2
mov ax, 4
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1
mov ax, 4
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 
mov ax, 20
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; Fila 2 

; y1 
mov ax, 4
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2
mov ax, 12
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 0
mov ax, 0
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 8
mov ax, 8
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; ==========================================================
; Fila 2 derecha: (pos_x+16, pos_y+4) → (pos_x+24, pos_y+8)
; ==========================================================

; y1 = pos_y + 4
mov ax, 4
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 8
mov ax, 8
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 16
mov ax, 16
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 24
mov ax, 24
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; ==========================================================
; Fila 4: (pos_x+4, pos_y+12) → (pos_x+12, pos_y+16)
; ==========================================================

; y1 = pos_y + 12
mov ax, 12
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 16
mov ax, 16
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 4
mov ax, 4
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 12
mov ax, 12
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; ==========================================================
; Fila 5: (pos_x+8, pos_y+16) → (pos_x+16, pos_y+20)
; ==========================================================

; y1 = pos_y + 16
mov ax, 16
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 20
mov ax, 20
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 8
mov ax, 8
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 16
mov ax, 16
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; ==========================================================
; Fila 6: (pos_x+12, pos_y+20) → (pos_x+20, pos_y+24)
; ==========================================================

; y1 = pos_y + 20
mov ax, 20
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 24
mov ax, 24
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 12
mov ax, 12
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 20
mov ax, 20
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; ==========================================================
; Fila 7: (pos_x+16, pos_y+24) → (pos_x+24, pos_y+32)
; ==========================================================

; y1 = pos_y + 24
mov ax, 24
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 32
mov ax, 32
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 16
mov ax, 16
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 24
mov ax, 24
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; ==========================================================
; Fila 8: (pos_x, pos_y+28) → (pos_x+8, pos_y+32)
; ==========================================================

; y1 = pos_y + 28
mov ax, 28
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 32
mov ax, 32
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 0
mov ax, 0
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 8
mov ax, 8
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; ==========================================================
; Fila 9: (pos_x+4, pos_y+32) → (pos_x+20, pos_y+36)
; ==========================================================

; y1 = pos_y + 32
mov ax, 32
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 36
mov ax, 36
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 4
mov ax, 4
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 20
mov ax, 20
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad

ENDM



; ==========================================
; LETRA P
; ==========================================
DIBUJAR_P MACRO pos_x, pos_y, color, escala


; ==========================================================
; Fila 1 - Lado izquierdo
; (pos_x, pos_y) → (pos_x+8, pos_y+36)
; ==========================================================

; y1 = pos_y + 0
mov ax, 0
mov bx, escala
mul bx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 36
mov ax, 36
mov bx, escala
mul bx
mov si, ax
add si, pos_y

; x1 = pos_x + 0
mov ax, 0
mov bx, escala
mul bx
mov di, ax
add di, pos_x

; x2 = pos_x + 8
mov ax, 8
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad



; ==========================================================
; Fila 1 (techo)
; (pos_x+8, pos_y) → (pos_x+20, pos_y+4)
; ==========================================================

; y1 = pos_y + 0
mov ax, 0
mov bx, escala
mul bx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 4
mov ax, 4
mov bx, escala
mul bx
mov si, ax
add si, pos_y

; x1 = pos_x + 8
mov ax, 8
mov bx, escala
mul bx
mov di, ax
add di, pos_x

; x2 = pos_x + 20
mov ax, 20
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad



; ==========================================================
; Fila 2 - Bloque superior derecho vertical
; (pos_x+16, pos_y+4) → (pos_x+24, pos_y+16)
; ==========================================================

; y1 = pos_y + 4
mov ax, 4
mov bx, escala
mul bx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 16
mov ax, 16
mov bx, escala
mul bx
mov si, ax
add si, pos_y

; x1 = pos_x + 16
mov ax, 16
mov bx, escala
mul bx
mov di, ax
add di, pos_x

; x2 = pos_x + 24
mov ax, 24
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad



; ==========================================================
; Fila 4 - Línea media
; (pos_x+8, pos_y+16) → (pos_x+20, pos_y+20)
; ==========================================================

; y1 = pos_y + 16
mov ax, 16
mov bx, escala
mul bx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 20
mov ax, 20
mov bx, escala
mul bx
mov si, ax
add si, pos_y

; x1 = pos_x + 8
mov ax, 8
mov bx, escala
mul bx
mov di, ax
add di, pos_x

; x2 = pos_x + 20
mov ax, 20
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


ENDM




; ==========================================
; LETRA A
; ==========================================
DIBUJAR_A MACRO pos_x, pos_y, color, escala

; ==========================================================
; Fila 1 - Punta superior
; (pos_x+8, pos_y) → (pos_x+16, pos_y+4)
; ==========================================================

; y1 = pos_y
mov cx, pos_y

; y2 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 8*escala
mov ax, 8
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 16*escala
mov ax, 16
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; Fila 2 - Banda horizontal superior
; (pos_x+4, pos_y+4) → (pos_x+20, pos_y+8)
; ==========================================================

; y1 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 8*escala
mov ax, 8
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 4*escala
mov ax, 4
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 20*escala
mov ax, 20
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; Fila 3 - Lado izquierdo vertical
; (pos_x, pos_y+8) → (pos_x+8, pos_y+36)
; ==========================================================

; y1 = pos_y + 8*escala
mov ax, 8
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 36*escala
mov ax, 36
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x
mov di, pos_x

; x2 = pos_x + 8*escala
mov ax, 8
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; Fila 3 - Lado derecho vertical
; (pos_x+16, pos_y+8) → (pos_x+24, pos_y+36)
; ==========================================================

; y1 = pos_y + 8*escala
mov ax, 8
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 36*escala
mov ax, 36
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 16*escala
mov ax, 16
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 24*escala
mov ax, 24
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; Fila 6 - Barra horizontal media
; (pos_x, pos_y+20) → (pos_x+24, pos_y+24)
; ==========================================================

; y1 = pos_y + 20*escala
mov ax, 20
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 24*escala
mov ax, 24
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x
mov di, pos_x

; x2 = pos_x + 24*escala
mov ax, 24
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad

ENDM


; ==========================================
; LETRA C
; ==========================================
DIBUJAR_C MACRO pos_x, pos_y, color, escala

; ==========================================================
; CUADRILATERO 1 (techo)
; (pos_x+4, pos_y)  →  (pos_x+20, pos_y+4)
; ==========================================================

; y1 = pos_y
mov cx, pos_y

; y2 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 4*escala
mov ax, 4
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 20*escala
mov ax, 20
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 2 (lado izquierdo)
; (pos_x, pos_y+4)  →  (pos_x+8, pos_y+32)
; ==========================================================

; y1 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 32*escala
mov ax, 32
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x
mov di, pos_x

; x2 = pos_x + 8*escala
mov ax, 8
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 3 (hueco derecho superior)
; (pos_x+16, pos_y+4)  →  (pos_x+24, pos_y+12)
; ==========================================================

; y1 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 12*escala
mov ax, 12
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 16*escala
mov ax, 16
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 24*escala
mov ax, 24
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 4 (hueco derecho inferior)
; (pos_x+16, pos_y+24)  →  (pos_x+24, pos_y+32)
; ==========================================================

; y1 = pos_y + 24*escala
mov ax, 24
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 32*escala
mov ax, 32
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 16*escala
mov ax, 16
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 24*escala
mov ax, 24
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 5 (base)
; (pos_x+4, pos_y+32) → (pos_x+20, pos_y+36)
; ==========================================================

; y1 = pos_y + 32*escala
mov ax, 32
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 36*escala
mov ax, 36
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 4*escala
mov ax, 4
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 20*escala
mov ax, 20
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad

ENDM





DIBUJAR_R MACRO pos_x, pos_y, color, escala

; ==========================================================
; CUADRILATERO 1 (fila 1 - parte superior)
; (pos_x, pos_y) → (pos_x+20, pos_y+4)
; ==========================================================

; y1 = pos_y
mov cx, pos_y

; y2 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x
mov di, pos_x

; x2 = pos_x + 20*escala
mov ax, 20
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 2 (fila 2 - lado izquierdo)
; (pos_x, pos_y+4) → (pos_x+8, pos_y+36)
; ==========================================================

; y1 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 36*escala
mov ax, 36
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x
mov di, pos_x

; x2 = pos_x + 8*escala
mov ax, 8
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 3 (derecha superior)
; (pos_x+16, pos_y+4) → (pos_x+24, pos_y+16)
; ==========================================================

; y1 = pos_y + 4*escala
mov ax, 4
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 16*escala
mov ax, 16
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 16*escala
mov ax, 16
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 24*escala
mov ax, 24
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 4 (bloque unión derecha)
; (pos_x+16, pos_y+16) → (pos_x+20, pos_y+20)
; ==========================================================

; y1 = pos_y + 16*escala
mov ax, 16
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 20*escala
mov ax, 20
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 16*escala
mov ax, 16
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 20*escala
mov ax, 20
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 5 (patita diagonal 1)
; (pos_x+8, pos_y+20) → (pos_x+16, pos_y+24)
; ==========================================================

; y1 = pos_y + 20*escala
mov ax, 20
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 24*escala
mov ax, 24
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 8*escala
mov ax, 8
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 16*escala
mov ax, 16
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 6 (patita diagonal 2)
; (pos_x+12, pos_y+24) → (pos_x+20, pos_y+28)
; ==========================================================

; y1 = pos_y + 24*escala
mov ax, 24
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 28*escala
mov ax, 28
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 12*escala
mov ax, 12
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 20*escala
mov ax, 20
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad


; ==========================================================
; CUADRILATERO 7 (patita diagonal 3)
; (pos_x+16, pos_y+28) → (pos_x+24, pos_y+36)
; ==========================================================

; y1 = pos_y + 28*escala
mov ax, 28
mov si, escala
mul si
add ax, pos_y
mov cx, ax

; y2 = pos_y + 36*escala
mov ax, 36
mov si, escala
mul si
add ax, pos_y
mov si, ax

; x1 = pos_x + 16*escala
mov ax, 16
mov di, escala
mul di
add ax, pos_x
mov di, ax

; x2 = pos_x + 24*escala
mov ax, 24
mov bx, escala
mul bx
add ax, pos_x
mov bx, ax

mov al, color
call DibujarQuad

ENDM


; ==========================================
; LETRA D (versión CORREGIDA: fila 1 y 9 con 4 bloques cada una)
; ==========================================
DIBUJAR_D MACRO pos_x, pos_y, color, escala

; =============================
; Fila 1: (pos_x), pos_y  → (pos_x+8), (pos_y+36)
; =============================

; y1 = pos_y + 0
mov ax, 0
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 36
mov ax, 36
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 0
mov ax, 0
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 8
mov ax, 8
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; =============================
; Fila 2: (pos_x+8,pos_y) → (pos_x+16,pos_y+4)
; =============================

; y1 = pos_y + 0
mov ax, 0
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 4
mov ax, 4
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 8
mov ax, 8
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 16
mov ax, 16
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; =============================
; Fila 3: (pos_x+12,pos_y+4) → (pos_x+20,pos_y+8)
; =============================

; y1 = pos_y + 4
mov ax, 4
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 8
mov ax, 8
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 12
mov ax, 12
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 20
mov ax, 20
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; =============================
; Fila 4: (pos_x+16,pos_y+8) → (pos_x+24,pos_y+28)
; =============================

; y1 = pos_y + 8
mov ax, 8
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 28
mov ax, 28
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 16
mov ax, 16
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 24
mov ax, 24
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; =============================
; Fila 5: (pos_x+12,pos_y+28) → (pos_x+20,pos_y+32)
; =============================

; y1 = pos_y + 28
mov ax, 28
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 32
mov ax, 32
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 12
mov ax, 12
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 20
mov ax, 20
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad


; =============================
; Fila 6 (parte inferior): (pos_x+8,pos_y+32) → (pos_x+16,pos_y+36)
; =============================

; y1 = pos_y + 32
mov ax, 32
mov cx, escala
mul cx
mov cx, ax
add cx, pos_y

; y2 = pos_y + 36
mov ax, 36
mov si, escala
mul si
mov si, ax
add si, pos_y

; x1 = pos_x + 8
mov ax, 8
mov di, escala
mul di
mov di, ax
add di, pos_x

; x2 = pos_x + 16
mov ax, 16
mov bx, escala
mul bx
mov bx, ax
add bx, pos_x

mov al, color
call DibujarQuad

ENDM
DIBUJAR_V_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1
    ;y1
    mov ax, 0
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
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ;y1
    mov ax, 0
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

    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
 mov al, color
    call DibujarQuad


ENDM



DIBUJAR_V MACRO pos_x, pos_y, color, escala
    ; Fila 1
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 7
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
    mov ax, 2
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 7
    mov si, escala
    mul si
    mov si, ax  
    add si, pos_y        
    ;x1
    mov ax, 4
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 6
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Fila 8
    ;y1
    mov ax, 7
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 8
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
    mov ax, 5
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
 mov al, color
    call DibujarQuad

    ; Fila 9
    ;y1
    mov ax, 8
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 9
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
    mov ax, 4
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

ENDM



;====================================================
;===================================================
;LETRAS MAS PEQUEÑAS PARA OPCIONES
;====================================================
;==================================================

; ---------------------------
; LETRA J
; ---------------------------
DIBUJAR_J_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1 (techo)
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
    mov ax, 0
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

    ;Columna Derecha
    ;y1
    mov ax, 0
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

    ;Fila 5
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
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ;Piso
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

ENDM

; ---------------------------
; LETRA O 
; ---------------------------
DIBUJAR_O_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
   mov al, color
    call DibujarQuad

    ;Columna Iz
    ;y1
    mov ax, 1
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
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
     mov al, color
    call DibujarQuad

    ; Columna Der
    ;y1
    mov ax, 1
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

    ;Piso
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
 mov al, color
    call DibujarQuad

ENDM



; ---------------------------
; LETRA U 
; ---------------------------

DIBUJAR_U_loco MACRO pos_x, pos_y, color, escala
    ; Columna izquierda (0-6)
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Columna derecha (0-6)
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

    ; Base inferior (5-6)
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

ENDM
; ---------------------------
; LETRA G
; (basada en la forma clásica; convertida a 2x2)
; ---------------------------
DIBUJAR_G_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1 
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ;Fila 3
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

    ; Columna
    ;y1
    mov ax, 1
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
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
     mov al, color
    call DibujarQuad

    ; columna 6
    ;y1
    mov ax, 2
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

    ; Fila 6
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

ENDM

; ---------------------------
; LETRA A
; ---------------------------
DIBUJAR_A_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

    ; Columna 1
    ;y1
    mov ax, 1
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
   mov al, color
    call DibujarQuad

    ;Columna 6
    ;y1
    mov ax, 1
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

    ; Fila 4 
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
     mov al, color
    call DibujarQuad

ENDM

; ---------------------------
; LETRA R 
; ---------------------------
DIBUJAR_R_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1 (top horizontal)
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
    mov ax, 0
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

    ; Fila 2 
    ;y1
    mov ax, 1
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

    ; Columna 
    ;y1
    mov ax, 1
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
     mov al, color
    call DibujarQuad

    ; Columna 6
    ;y1
    mov ax, 1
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

    ; Fila 4 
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
   mov al, color
    call DibujarQuad
   
    ; Fila 5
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

    ; FILA 6
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

ENDM
;----------
; LETRA P
;---------------
DIBUJAR_P_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1 (top horizontal)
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
    mov ax, 0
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

    ; Fila 2 
    ;y1
    mov ax, 1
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

    ; Columna 
    ;y1
    mov ax, 1
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
     mov al, color
    call DibujarQuad

    ; Columna 6
    ;y1
    mov ax, 1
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

    ; Fila 4 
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad

ENDM
; ---------------------------
; LETRA D
; (versión convertida a 2x2)
; ---------------------------
DIBUJAR_D_PE MACRO pos_x, pos_y, color, escala
    ;Fila 1 (superior - 4 bloques)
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
    mov ax, 0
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
    
    ;Columna 1
    ;y1
    mov ax, 1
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
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
     mov al, color
    call DibujarQuad

    ;Columna 2
    ;y1
    mov ax, 1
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
    
    ;Fila inferior
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

ENDM

; ---------------------------
; LETRA I
; ---------------------------
DIBUJAR_I_PE MACRO pos_x, pos_y, color, escala
    ;Techo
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
    mov ax, 0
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

    ;Columna
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

    ;Piso
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad

ENDM

; ---------------------------
; LETRA S
; (convertida a 2x2)
; ---------------------------
DIBUJAR_S_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1 (arriba)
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
     mov al, color
    call DibujarQuad

    ; Fila 2 (izq + hueco der)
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
  mov al, color
    call DibujarQuad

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

    ; Fila 3 (medio alto)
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

    ; Fila 4 (centro)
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

    ; Fila 5 (bajo)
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
    mov ax, 0
    mov di, escala      
    mul di         
    mov di, ax  
    add di, pos_x  
    ;x2
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
  mov al, color
    call DibujarQuad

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

    ; Fila 6 (base)
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad

ENDM

; ---------------------------
; LETRA E
; (convertida a 2x2)
; ---------------------------
DIBUJAR_E_PE MACRO pos_x, pos_y, color, escala
    ; Fila 1 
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
    mov ax, 0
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

    ;Columna 1
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad
    
    ;Fila 3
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad

    ;Fila 4
    ;y1
    mov ax, 5
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 4
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
    mov al, color
    call DibujarQuad

ENDM

; ---------------------------
; LETRA N
; (convertida a 2x2)
; ---------------------------
DIBUJAR_N_PE MACRO pos_x, pos_y, color, escala
    ; Columna 1 
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad

    ;Columna 2
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

    ;Centro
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
; ---------------------------
; LETRA Ñ
; (convertida a 2x2)
; ---------------------------
DIBUJAR_Ne_PE MACRO pos_x, pos_y, color, escala
    ;Rayita
    ;y1
    mov ax, -2
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, -1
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
    mov ax, 3
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad
    
    ; Columna 1 
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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
    mov ax, 1
    mov bx, escala      
    mul bx         
    mov bx, ax  
    add bx, pos_x 
      mov al, color
    call DibujarQuad

    ;Columna 2
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

    ;Centro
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
; ---------------------------
; LETRA T
; ---------------------------

DIBUJAR_T_PE MACRO pos_x, pos_y, color, escala
    ;Rayita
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
    mov ax, 0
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
    
    ; Columna 1 
    ;y1
    mov ax, 0
    mov cx, escala
    mul cx
    mov cx, ax
    add cx, pos_y          
    ;y2
    mov ax, 6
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

ENDM


.code
DibujarQuad PROC NEAR
    push ax
    push bx
    push cx
    push dx
    push si
    mov [y1], cx        
    mov [y2], SI        
    mov [x1], di    
    mov [x2], bx        
    mov [col],al 

    DIBUJAR_CUADRILATERO [x1], [y1], [x2], [y2], [col] 

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
DibujarQuad ENDP


; ==========================================
;   MACRO: DIBUJAR TÍTULO COMPLETO
;           ¨SPACE  INVADERS"
; ==========================================
DIBUJAR_TITULO MACRO pos_x, pos_y, color
    
    DIBUJAR_S (pos_x- 4), pos_y, color,1
    DIBUJAR_P (pos_x+26), pos_y, color,1
    DIBUJAR_A (pos_x+56), pos_y, color,1
    DIBUJAR_C (pos_x+86), pos_y, color,1
    DIBUJAR_E_PE (pos_x+116), pos_y, color, 6

    DIBUJAR_I_PE (pos_x-42), (pos_y+40), color, 6
    DIBUJAR_N_PE (pos_x-16), (pos_y+40), color,6
    DIBUJAR_V (pos_x+14), (pos_y+40), color, 4
    DIBUJAR_A (pos_x+44), (pos_y+40), color,1
    DIBUJAR_D (pos_x+74), (pos_y+40), color,1
    DIBUJAR_E_PE (pos_x+104), (pos_y+40), color, 6
    DIBUJAR_R (pos_x+134), (pos_y+40), color,1
    DIBUJAR_S (pos_x+164), (pos_y+40), color,1
ENDM


; ==========================================
; MACRO: DIBUJAR OPCIONES
; "JUGAR - DISEÑO - PUNTAJES"
; ==========================================
DIBUJAR_OPCIONES MACRO pos_x, pos_y, color    

    
    DIBUJAR_J_PE (pos_x), (pos_y), color,2
    DIBUJAR_U_loco (pos_x+10), (pos_y), color,2
    DIBUJAR_G_PE (pos_x+20), (pos_y), color,2
    DIBUJAR_A_PE (pos_x+30), (pos_y), color,2
    DIBUJAR_R_PE (pos_x+40), (pos_y), color,2

    DIBUJAR_D_PE (pos_x), (pos_y+20), color, 2
    DIBUJAR_I_PE (pos_x+10), (pos_y+20), color,2
    DIBUJAR_S_PE (pos_x+20), (pos_y+20), color, 2
    DIBUJAR_E_PE (pos_x+30), (pos_y+20), color, 2
    DIBUJAR_Ne_PE (pos_x+40), (pos_y+20), color,2
    DIBUJAR_O_PE (pos_x+50), (pos_y+20), color,2

    DIBUJAR_P_PE (pos_x), (pos_y+40), color, 2
    DIBUJAR_U_loco (pos_x+10), (pos_y+40), color,2
    DIBUJAR_N_PE (pos_x+20), (pos_y+40), color,2
    DIBUJAR_T_PE (pos_x+30), (pos_y+40), color,2
    DIBUJAR_A_PE (pos_x+40), (pos_y+40), color,2
    DIBUJAR_J_PE (pos_x+50), (pos_y+40), color,2
    DIBUJAR_E_PE (pos_x+60), (pos_y+40), color,2
    DIBUJAR_S_PE (pos_x+70), (pos_y+40), color, 2

ENDM




DIBUJAR_PUNTERO MACRO pos_x, pos_y, color 
    ; ----- Cuadrilátero 1 -----

    mov di, pos_x
    sub di, 4
    mov cx, pos_y
    sub cx, 4
    mov bx, pos_x
    mov si, pos_y
    add si, 1
    mov al, color

    call DibujarQuad

    ; ----- Cuadrilátero 2 -----
    mov di, pos_x
    mov cx, pos_y
    mov bx, pos_x
    add bx, 4
    mov si, pos_y
    add si, 4
    mov al, color

    call DibujarQuad

    ; ----- Cuadrilátero 3 -----
    mov di, pos_x
    sub di, 4
    mov cx, pos_y
    sub cx, 1
    mov bx, pos_x
    mov si, pos_y
    add si, 8
    mov al, color

    call DibujarQuad

ENDM

; ==========================================
; MACRO: MENÚ DE INICIO PRINCIPAL
; Retorna en AX: 1=Jugar, 2=Diseño, 3=Ranking, 0=Salir
; ==========================================
MENU_PRINCIPAL MACRO opcion_menu
    LOCAL esperar_menu, mover_arriba, mover_abajo
    LOCAL opcion_salir_menu, confirmar_opcion
    LOCAL fin_menu_principal, arriba_2, arriba_3, abajo_1, abajo_2 


    push bx
    push cx
    push dx

    mov ax, 0013h
    int 10h
    
    mov dx, opcion_menu

    ; DIBUJAR TÍTULO Y OPCIONES
    DIBUJAR_TITULO   90, 40, 10 
    DIBUJAR_OPCIONES 140, 125, 15  

    ; ===== CONFIGURAR PUNTERO =====
    mov dx, 1

    mov ax, 125
    mov cx, 129
    call DIBUJAR_PUNTERO_PROC
     ; 1=Jugar (posición inicial)

; ===== LOOP DE TECLAS =====
esperar_menu:
    mov ah, 0
    int 16h

    ; Flecha ARRIBA
    cmp ah, 48h
    je mover_arriba

    ; Flecha ABAJO
    cmp ah, 50h
    je mover_abajo

    ; ENTER
    cmp al, 13
    je confirmar_opcion

    ; ESC
    cmp al, 27
    je opcion_salir_menu

    jmp esperar_menu


; ===== MOVER PUNTERO ARRIBA =====
mover_arriba:
    cmp dx, 1
    je esperar_menu      ; Si es 1, no hacer nada (ya está arriba)

    cmp dx, 2
    je arriba_2          ; Si es 2, ir a arriba_2

    cmp dx, 3
    je arriba_3          ; Si es 3, ir a arriba_3
    jmp esperar_menu

arriba_2:

    mov ax, 125
    mov cx, 149
    call BORRAR_PUNTERO_PROC

    mov ax, 125
    mov cx, 129
    call DIBUJAR_PUNTERO_PROC

    mov dx, 1
    jmp esperar_menu

arriba_3:


    mov ax, 125
    mov cx, 169
    call BORRAR_PUNTERO_PROC

    mov ax, 125
    mov cx, 149
    call DIBUJAR_PUNTERO_PROC

    mov dx, 2
    jmp esperar_menu


; ===== MOVER PUNTERO ABAJO =====
mover_abajo: 
    cmp dx, 1
    je abajo_1           ; Si es 1, ir a abajo_1

    cmp dx, 2
    je abajo_2           ; Si es 2, ir a abajo_2

    cmp dx, 3
    je esperar_menu      ; Si es 3, no hacer nada (ya está abajo)
    jmp esperar_menu

abajo_1:

    mov ax, 125
    mov cx, 129
    call BORRAR_PUNTERO_PROC

    mov ax, 125
    mov cx, 149
    call DIBUJAR_PUNTERO_PROC

    mov dx, 2
    jmp esperar_menu

abajo_2:
    mov ax, 125
    mov cx, 149
    call BORRAR_PUNTERO_PROC

    mov ax, 125
    mov cx, 169
    call DIBUJAR_PUNTERO_PROC
    mov dx, 3
    jmp esperar_menu

; ===== CONFIRMAR =====
confirmar_opcion:
    mov ax, dx
    jmp fin_menu_principal


; ===== ESC =====
opcion_salir_menu:
    mov ax, 0
    jmp fin_menu_principal


; ===== LIMPIEZA =====
fin_menu_principal:
    pop dx
    pop cx
    pop bx
ENDM

; ==========================================
; MACRO: VOLVER AL MENÚ
; ==========================================
VOLVER_AL_MENU MACRO
    mov ax, 0003h
    int 10h
    MENU_PRINCIPAL 1
ENDM


; ==========================================
; DIBUJAR PUNTERO 
; ==========================================

DIBUJAR_PUNTERO_PROC PROC NEAR
    push ax
    push cx
    mov x_au, ax
    mov y_au, cx
    DIBUJAR_PUNTERO [x_au], [y_au], 15
    pop cx 
    pop ax
    ret
DIBUJAR_PUNTERO_PROC ENDP

BORRAR_PUNTERO_PROC PROC NEAR
    push ax
    push cx
    mov x_au, ax
    mov y_au, cx
    DIBUJAR_PUNTERO [x_au], [y_au], 0
   
    pop cx 
    pop ax
    ret
BORRAR_PUNTERO_PROC ENDP


; ==========================================
; MENU GAME OVER
; ==========================================
MENU_GAMEOVER PROC NEAR
    
    push ax
    push bx
    push cx
    push dx
    
    mov game_over_activo, 1
    mov opcion_seleccionada, 0
    
    mov ax, 0003h
    int 10h     
    
    mov ax, 0013h
    int 10h

    ; Dibujar título GAME OVER
    DIBUJAR_G_PE 100, 15, 15, 6
    DIBUJAR_A 130, 15, 15, 1
    DIBUJAR_M 160, 15, 15, 6
    DIBUJAR_E_PE 195, 15, 15, 6

    DIBUJAR_O_PE 102, 65, 15, 6
    DIBUJAR_V 132, 65, 15, 4
    DIBUJAR_E_PE 162, 65, 15, 6
    DIBUJAR_R 192, 65, 15, 1

    mov ax, puntaje_global    
    DIGITOS_PUNTAJES ax
    DIBUJAR_PUNTAJE digito_1, digito_2, digito_3, digito_4, digito_5, 130, 115

    ; Dibujar opciones

    DIBUJAR_R_PE 140, 140, 15, 2
    DIBUJAR_E_PE 150, 140, 15, 2
    DIBUJAR_I_PE 160, 140, 15, 2
    DIBUJAR_N_PE 170, 140, 15, 2
    DIBUJAR_T_PE 180, 140, 15, 2

    DIBUJAR_M 140, 160, 15, 2
    DIBUJAR_E_PE 152, 160, 15, 2
    DIBUJAR_N_PE 162, 160, 15, 2
    DIBUJAR_U_loco 172, 160, 15, 2

    DIBUJAR_S_PE 140, 180, 15, 2
    DIBUJAR_A_PE 150, 180, 15, 2
    DIBUJAR_L 160, 180, 15, 2
    DIBUJAR_I_PE 170, 180, 15, 2
    DIBUJAR_R_PE 180, 180, 15, 2

    ; ===== CONFIGURAR PUNTERO INICIAL =====
    mov dx, 0  ; 0=Reintentar (posición inicial)
    
    mov ax, 125
    mov cx, 145
    call DIBUJAR_PUNTERO_PROC

bucle_menu_go:
    ; Esperar entrada del usuario
    mov ah, 00h
    int 16h
    
    
    ; Flecha arriba
    cmp ah, 48h
    je mover_arriba_go
    
    ; Flecha abajo
    cmp ah, 50h
    je mover_abajo_go
    
    ; ENTER
    cmp ah, 1Ch
    je seleccionar_opcion_go
    
    jmp bucle_menu_go



; ===== MOVER PUNTERO ARRIBA =====
mover_arriba_go:
    cmp dx, 0
    je bucle_menu_go      ; Si es 0, no hacer nada (ya está arriba)

    cmp dx, 1
    je arriba_2_go        ; Si es 1, ir a arriba_2

    cmp dx, 2
    je arriba_3_go        ; Si es 2, ir a arriba_3
     
    jmp bucle_menu_go

arriba_2_go:
    ; Borrar puntero en posición 1 
    mov ax, 125
    mov cx, 165
    call BORRAR_PUNTERO_PROC

    ; Dibujar puntero en posición 0 
    mov ax, 125
    mov cx, 145
    call DIBUJAR_PUNTERO_PROC

    mov dx, 0
    jmp bucle_menu_go

arriba_3_go:
    ; Borrar puntero en posición 2
    mov ax, 125
    mov cx, 185
    call BORRAR_PUNTERO_PROC

    ; Dibujar puntero en posición 1
    mov ax, 125
    mov cx, 165
    call DIBUJAR_PUNTERO_PROC

    mov dx, 1
    jmp bucle_menu_go


; ===== MOVER PUNTERO ABAJO =====
mover_abajo_go:
    cmp dx, 0
    je abajo_1_go         ; Si es 0, ir a abajo_1

    cmp dx, 1
    je abajo_2_go         ; Si es 1, ir a abajo_2

    cmp dx, 2              ; Si es 2, no hacer nada (ya está abajo)
    jmp bucle_menu_go

abajo_1_go:
    ; Borrar puntero en posición 0 (155)
    mov ax, 125
    mov cx, 145
    call BORRAR_PUNTERO_PROC

    ; Dibujar puntero en posición 1 (175)
    mov ax, 125
    mov cx, 165
    call DIBUJAR_PUNTERO_PROC

    mov dx, 1
    jmp bucle_menu_go

abajo_2_go:
    ; Borrar puntero en posición 1
    mov ax, 125
    mov cx, 165
    call BORRAR_PUNTERO_PROC

    ; Dibujar puntero en posición 2
    mov ax, 125
    mov cx, 185
    call DIBUJAR_PUNTERO_PROC

    mov dx, 2
    jmp bucle_menu_go


; ===== CONFIRMAR OPCIÓN =====
seleccionar_opcion_go:
    ; Guardar la opción seleccionada en DL para devolverla
    mov al, dl
    mov opcion_seleccionada, al
    
    mov puntaje_total, 0
    mov jugador_vidas, 3
    jmp fin_menu_go



; ===== FIN DEL MENÚ =====
fin_menu_go:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
MENU_GAMEOVER ENDP










