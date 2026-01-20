org 100h

.data
    msg_input db "Masukkan password: $"
    msg_ok    db 13,10,"Password KUAT$"
    msg_fail  db 13,10,"Password LEMAH$"

    password   db 30 dup(?)
    len        db 0
    has_upper  db 0
    has_digit  db 0
    has_symbol db 0

.code
start:
    ; tampilkan pesan input
    mov ah, 09h
    lea dx, msg_input
    int 21h

    lea si, password
    mov cx, 0

input_loop:
    mov ah, 01h
    int 21h
    cmp al, 13          ; ENTER
    je cek

    mov [si], al
    inc si
    inc cx

    ; cek huruf besar
    cmp al, 'A'
    jb cek_digit
    cmp al, 'Z'
    jbe set_upper

cek_digit:
    cmp al, '0'
    jb cek_symbol
    cmp al, '9'
    jbe set_digit

cek_symbol:
    cmp al, '!'
    jb lanjut
    cmp al, '/'
    jbe set_symbol

lanjut:
    jmp input_loop

set_upper:
    mov has_upper, 1
    jmp lanjut

set_digit:
    mov has_digit, 1
    jmp lanjut

set_symbol:
    mov has_symbol, 1
    jmp lanjut

cek:
    mov len, cl

    ; cek panjang
    cmp len, 8
    jb lemah

    ; syarat wajib
    cmp has_upper, 1
    jne lemah
    cmp has_digit, 1
    jne lemah
    cmp has_symbol, 1
    jne lemah

    ; KUAT
    mov ah, 09h
    lea dx, msg_ok
    int 21h
    jmp selesai

lemah:
    mov ah, 09h
    lea dx, msg_fail
    int 21h

selesai:
    mov ah, 4Ch
    int 21h

end start
