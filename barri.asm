DIBUJAR_BARRICADA MACRO barricada_x1, barricada_x2, barricada_y1, barricada_y2
    ; Usamos LOCAL para que las etiquetas Dibujar_filas y Dibujar_pixel
    ; sean únicas si la macro se llama varias veces.
    LOCAL Dibujar_filas, Fin_Fila, Barricada_Fin, Dibujar_pixel

    push ax
    push bx
    push cx
    push dx

    ; --- Configuración inicial del pixel ---
    mov al, 04h          ; Color del pixel:
    mov ah, 0Ch          ; Función INT 10h: Escribir Pixel
    mov bh, 0            ; Página de video (siempre 0 en modo 13h)

    ; Definición de la Barricada:
    ; Y_INICIO = 80, Y_FIN = 119 (40 filas)
    ; X_INICIO = 120, X_FIN = 199 (80 columnas)

    ; --- Bucle Exterior: Filas (Coordenada Y en DX) ---
    mov dx, barricada_y1            ; Iniciar en la fila Y=80
Dibujar_filas:
    cmp dx, barricada_y2          ; ¿Hemos dibujado hasta Y=119? (120 es el límite)
    jge Barricada_Fin    ; Si es >=, terminar de dibujar

    ; --- Bucle Interior: Columnas (Coordenada X en CX) ---
    mov cx, barricada_x1
Dibujar_pixel:
    cmp cx, barricada_x2
    jge Fin_Fila         ; Si es >=, terminar esta fila

    int 10h              ; Llama a la BIOS para dibujar el pixel en (CX, DX)

    inc cx               ; Mover a la siguiente columna (X + 1)
    jmp Dibujar_pixel

Fin_Fila:
    inc dx               ; Mover a la siguiente fila (Y + 1)
    jmp Dibujar_filas

Barricada_Fin:
    pop dx
    pop cx
    pop bx
    pop ax
ENDM

DETECTAR_COLISION_BALA_BARRICADA MACRO barricada_x1, barricada_x2, barricada_y1, barricada_y2
    LOCAL verificar_bala_alien, desgastar_barricada, fin_barricada
    LOCAL buscar_pixel_rojo, encontro_rojo, no_encontro_rojo
    LOCAL desgastar_barricada_alien, buscar_pixel_rojo_alien, encontro_rojo_alien, no_encontro_rojo_alien
    LOCAL desactivar_bala_jugador, desactivar_bala_alien, desactivar_bala_correspondiente

    push ax
    push bx
    push cx
    push dx
    push si

    mov barricades.quien_colisono_barricada, 0
    ; ==========================================
    ; VERIFICAR COLISIÓN CON BALA DEL JUGADOR
    ; ==========================================
    cmp bala.bala_activa, 0
    je verificar_bala_alien

    ; Verificar si bala.bala_x dentro del rango X
    mov ax, bala.bala_x
    cmp ax, barricada_x1
    jl verificar_bala_alien
    cmp ax, barricada_x2
    jg verificar_bala_alien

    ; Verificar si bala.bala_y dentro del rango Y
    mov ax, bala.bala_y
    cmp ax, barricada_y1
    jl verificar_bala_alien
    cmp ax, barricada_y2
    jg verificar_bala_alien

    ; ¡COLISIÓN CON BALA DEL JUGADOR!
    mov cx, bala.bala_x
    mov dx, bala.bala_y
    mov barricades.quien_colisono_barricada, 2
    jmp desgastar_barricada

verificar_bala_alien:
    ; ==========================================
    ; VERIFICAR COLISIÓN CON BALA ALIEN
    ; ==========================================
    cmp bala_alien.bala_activa, 0
    je fin_barricada

    ; Verificar si bala_alien.bala_x dentro del rango X
    mov ax, bala_alien.bala_x
    cmp ax, barricada_x1
    jl fin_barricada
    cmp ax, barricada_x2
    jg fin_barricada

    ; Verificar si bala_alien.bala_y dentro del rango Y
    mov ax, bala_alien.bala_y
    cmp ax, barricada_y1
    jl fin_barricada
    cmp ax, barricada_y2
    jg fin_barricada

    ; ¡COLISIÓN CON BALA ALIEN!
    mov cx, bala_alien.bala_x
    mov dx, bala_alien.bala_y
    mov barricades.quien_colisono_barricada, 1
    jmp desgastar_barricada_alien

desgastar_barricada_alien:
    ; ==========================================
    ; BUSCAR PIXEL ROJO HACIA ABAJO (desde Y actual)
    ; ==========================================
    ; CX = bala_alien.bala_x, DX = bala_alien.bala_y
    ; Buscar desde bala.bala_y hacia abajo hasta barricada_y2

    mov bx, dx              ; BX = y actual (empezar desde donde está la bala)

buscar_pixel_rojo_alien:
    cmp bx, barricada_y2    ; ¿Llegamos al límite inferior?
    jg no_encontro_rojo_alien     ; Si es >, no encontramos nada

    ; Leer píxel en (cx, bx)
    mov dx, bx
    mov ah, 0Dh            ; Función leer píxel
    mov al, 0              ; Dummy
    mov bh, 0              ; Página 0
    int 10h
    ; AL ahora contiene el color del píxel

    ; Comparar si es rojo (color 04h)
    cmp al, 04h
    je encontro_rojo_alien

    ; Si es negro (00h), seguir buscando hacia abajo
    inc bx                  ; Bajar hacia abajo (aumentar Y)
    jmp buscar_pixel_rojo_alien

encontro_rojo_alien:
    ; ==========================================
    ; DESTRUIR ÁREA 7x7 ALREDEDOR DEL PÍXEL ROJO
    ; ==========================================

    mov ah, 0Ch
    mov al, 0               ; Color negro (destruir)
    mov bh, 0

    ; Usar BX como nueva Y (donde encontramos el rojo)
    mov dx, bx

    ; Fila 1 del área 7x7
    sub cx, 3               ; Mover 3 píxeles a la izquierda
    sub dx, 3               ; Mover 3 píxeles arriba
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 2 del área 7x7
    sub cx, 6               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 3 del área 7x7
    sub cx, 6               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 4 del área 7x7
    sub cx, 6               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 5 del área 7x7
    sub cx, 6               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 6 del área 7x7
    sub cx, 6               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 7 del área 7x7
    sub cx, 6               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Desactivar bala alien
    call limpiar_bala_alien
    mov bala_alien.bala_activa, 0

    mov barricades.quien_colisono_barricada, 0
    jmp fin_barricada

no_encontro_rojo_alien:
    ; ==========================================
    ; NO ENCONTRÓ ROJO - DEJAR PASAR LA BALA
    ; ==========================================
    jmp fin_barricada

desgastar_barricada:
    ; ==========================================
    ; BUSCAR PIXEL ROJO HACIA ARRIBA
    ; ==========================================
    ; CX = bala.bala_x, DX = bala.bala_y
    ; Buscar desde bala.bala_y hacia arriba hasta barricada_y1

    mov bx, dx              ; BX = y actual (empezar desde donde está la bala)

buscar_pixel_rojo:
    cmp bx, barricada_y1    ; ¿Llegamos al límite superior?
    jl no_encontro_rojo     ; Si es <, no encontramos nada

    ; Leer píxel en (cx, bx)
    mov ah, 0Dh            ; Función leer píxel
    mov al, 0              ; Dummy
    mov bh, 0              ; Página 0
    int 10h
    ; AL ahora contiene el color del píxel

    ; Comparar si es rojo (color 04h)
    cmp al, 04h
    je encontro_rojo

    ; Si es negro (00h), seguir buscando hacia arriba
    dec bx                  ; Bajar hacia arriba (disminuir Y)
    jmp buscar_pixel_rojo

encontro_rojo:
    ; ==========================================
    ; DESTRUIR ÁREA 4x4 ALREDEDOR DEL PÍXEL ROJO
    ; ==========================================
    mov ah, 0Ch
    mov al, 0               ; Color negro (destruir)
    mov bh, 0

    ; Usar BX como nueva Y (donde encontramos el rojo)
    mov dx, bx

    ; Fila 1 del área 4x4
    sub cx, 2               ; Mover 2 píxeles a la izquierda
    sub dx, 1               ; Mover 1 píxel arriba
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 2 del área 4x4
    sub cx, 3               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 3 del área 4x4
    sub cx, 3               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Fila 4 del área 4x4
    sub cx, 3               ; Volver a la izquierda
    inc dx                  ; Bajar una fila
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h
    inc cx
    int 10h

    ; Desactivar bala
    jmp desactivar_bala_correspondiente

no_encontro_rojo:
    ; ==========================================
    ; NO ENCONTRÓ ROJO - DEJAR PASAR LA BALA
    ; ==========================================
    jmp fin_barricada

desactivar_bala_correspondiente:
    ; ¿Qué bala colisionó?
    cmp barricades.quien_colisono_barricada, 2
    je desactivar_bala_jugador
    cmp barricades.quien_colisono_barricada, 1
    je desactivar_bala_alien
    jmp fin_barricada

desactivar_bala_jugador:
    ; Desactivar bala del jugador
    mov bala.bala_activa, 0
    mov barricades.quien_colisono_barricada, 0
    call limpiar_bala
    jmp fin_barricada

desactivar_bala_alien:
    ; Desactivar bala alien
    call limpiar_bala_alien
    mov bala_alien.bala_activa, 0
    mov barricades.quien_colisono_barricada, 0
    jmp fin_barricada

fin_barricada:
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
ENDM

.code
barricadas PROC
    push ax

    ; Dibujar barricadas solo la primera vez
    cmp barricades.barricadas_dibu, 1
    je solo_verificar_colisiones

    ; Primera vez: dibujar las 3 barricadas
    DIBUJAR_BARRICADA barricades.barricada1_x1, barricades.barricada1_x2, barricades.barricada1_y1, barricades.barricada1_y2
    DIBUJAR_BARRICADA barricades.barricada2_x1, barricades.barricada2_x2, barricades.barricada2_y1, barricades.barricada2_y2
    DIBUJAR_BARRICADA barricades.barricada3_x1, barricades.barricada3_x2, barricades.barricada3_y1, barricades.barricada3_y2
    mov barricades.barricadas_dibu, 1 ;Le anexo 1 a la variable para decir que ya fueron dibujadas

solo_verificar_colisiones:
    ; Verificar colisiones SIEMPRE (cada frame)
    DETECTAR_COLISION_BALA_BARRICADA barricades.barricada1_x1, barricades.barricada1_x2, barricades.barricada1_y1, barricades.barricada1_y2
    DETECTAR_COLISION_BALA_BARRICADA barricades.barricada2_x1, barricades.barricada2_x2, barricades.barricada2_y1, barricades.barricada2_y2
    DETECTAR_COLISION_BALA_BARRICADA barricades.barricada3_x1, barricades.barricada3_x2, barricades.barricada3_y1, barricades.barricada3_y2


    pop ax
    ret
barricadas ENDP