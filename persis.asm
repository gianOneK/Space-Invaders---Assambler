;====================================================
;  ARCHIVO PARA LOGICA DE PERSISTENCIA
;====================================================

.code
actualizar_top_3 PROC
    push ax
    push bx
    push cx
    push dx
    
    mov bx, ax  ; BX = nuevo puntaje
    
    ; ============ VERIFICAR POSICIÓN 1 ============
    cmp bx, top_puntaje_1
    jbe verificar_pos_2
    
    ; Es mayor que #1 → Nuevo #1
    ; Desplazar: 1→2, 2→3
    mov cx, top_puntaje_1
    mov dx, top_puntaje_2
    
    mov top_puntaje_3, dx       ; 2 → 3
    mov top_puntaje_2, cx       ; 1 → 2
    mov top_puntaje_1, bx       ; nuevo → 1
    
    jmp guardar_top3
    
    ; ============ VERIFICAR POSICIÓN 2 ============
verificar_pos_2:
    cmp bx, top_puntaje_2
    jbe verificar_pos_3
    
    ; Es mayor que #2 pero menor que #1 → Nuevo #2
    ; Desplazar: 2→3
    mov cx, top_puntaje_2
    
    mov top_puntaje_3, cx       ; 2 → 3
    mov top_puntaje_2, bx       ; nuevo → 2
    
    jmp guardar_top3
    
    ; ============ VERIFICAR POSICIÓN 3 ============
verificar_pos_3:
    cmp bx, top_puntaje_3
    jbe no_entra_top3           ; No entra en top 3
    
    ; Es mayor que #3 pero menor que #2 → Nuevo #3
    mov top_puntaje_3, bx
    
guardar_top3:
    call guardar_top_3_archivo

no_entra_top3:
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
actualizar_top_3 ENDP


;====================================================
; PROCEDIMIENTO: GUARDAR TOP 3 EN ARCHIVO
;====================================================

guardar_top_3_archivo PROC
    push ax
    push bx
    push cx
    push dx
    
    ; Crear archivo
    mov ah, 3Ch
    mov cx, 0
    lea dx, [archivo_puntajes]
    int 21h
    jc error_guardar_top3
    
    mov bx, ax
    
    ; Escribir 6 bytes (3 puntajes × 2 bytes)
    mov ah, 40h
    mov cx, 6
    lea dx, [top_puntaje_1]
    int 21h
    jc error_escribir_top3
    cmp ax, 6
    jne error_escribir_top3
    
    ; Cerrar archivo
    mov ah, 3Eh
    int 21h
    jc error_guardar_top3
    mov error_persistencia, 0
    jmp fin_guardar_top3

error_escribir_top3:
    mov ah, 3Eh
    int 21h
    
error_guardar_top3:
    mov error_persistencia, 1
    call mostrar_error_persistencia

fin_guardar_top3:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
guardar_top_3_archivo ENDP


;====================================================
; PROCEDIMIENTO: CARGAR TOP 3 DEL ARCHIVO
;====================================================

cargar_top_3_archivo PROC
    push ax
    push bx
    push cx
    push dx
    
    mov error_persistencia, 0

    ; Abrir archivo (función 3Dh)
    mov ah, 3Dh      ; ← ABRIR archivo
    mov al, 0        ; Modo lectura
    lea dx, archivo_puntajes
    int 21h
    jc archivo_top3_no_existe    ; Si hay error, inicializa en 0
    
    mov bx, ax       ; File Handle
    
    ; Leer 6 bytes
    mov ah, 3Fh
    mov cx, 6
    lea dx, [top_puntaje_1]
    int 21h
    jc error_leer_top3
    cmp ax, 6
    jne error_leer_top3
    
    ; Cerrar archivo
    mov ah, 3Eh
    int 21h
    jc error_cerrar_top3

    mov ax, top_puntaje_1
    cmp ax, top_puntaje_2
    jb archivo_top3_incompleto
    mov ax, top_puntaje_2
    cmp ax, top_puntaje_3
    jb archivo_top3_incompleto
    
    jmp fin_cargar_top3

error_leer_top3:
    mov ah, 3Eh
    int 21h
    jmp archivo_top3_incompleto

error_cerrar_top3:
    mov error_persistencia, 1
    call mostrar_error_persistencia
    jmp fin_cargar_top3

archivo_top3_incompleto:
    mov error_persistencia, 1
    mov top_puntaje_1, 0
    mov top_puntaje_2, 0
    mov top_puntaje_3, 0
    call mostrar_error_persistencia
    jmp fin_cargar_top3
    
archivo_top3_no_existe:
    ; Inicializar en 0
    mov top_puntaje_1, 0
    mov top_puntaje_2, 0
    mov top_puntaje_3, 0
    
fin_cargar_top3:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
cargar_top_3_archivo ENDP


mostrar_error_persistencia PROC
    push ax
    push bx
    push cx
    push dx

    mov ax, 0003h
    int 10h

    mov ah, 09h
    lea dx, error_persistencia_msg
    int 21h

    mov ah, 00h
    int 16h

    mov ax, 0013h
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax
    ret
mostrar_error_persistencia ENDP





;====================================================
; PROCEDIMIENTO: MOSTRAR TOP 3 EN PANTALLA
;====================================================

mostrar_top_3 PROC
    push ax
    push bx
    push cx
    push dx
    
    LETRERO_punta  60, 30
    ; Puntaje #1
    mov ax, top_puntaje_1
    DIGITOS_PUNTAJES ax
    DIBUJAR_PUNTAJE digito_1, digito_2, digito_3, digito_4, digito_5, 130, 100
    
    ; Puntaje #2
    mov ax, top_puntaje_2
    DIGITOS_PUNTAJES ax
    DIBUJA_DIGITO digito_1, (130+40), (124-1)
    DIBUJA_DIGITO digito_2, (130+45), (124-1)
    DIBUJA_DIGITO digito_3, (130+50), (124-1)
    DIBUJA_DIGITO digito_4, (130+55), (124-1)
    DIBUJA_DIGITO digito_5, (130+60), (124-1)
    
    ; Puntaje #3
    mov ax, top_puntaje_3
    DIGITOS_PUNTAJES ax
   
    DIBUJA_DIGITO digito_1, (130+40), (150-1)
    DIBUJA_DIGITO digito_2, (130+45), (150-1)
    DIBUJA_DIGITO digito_3, (130+50), (150-1)
    DIBUJA_DIGITO digito_4, (130+55), (150-1)
    DIBUJA_DIGITO digito_5, (130+60), (150-1)
    

    jmp fin_mostrar_top3

    
fin_mostrar_top3:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
mostrar_top_3 ENDP

