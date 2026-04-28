		;.model flat, C
		.data


		
	; dirV1 --> RCX --> RBX  
	; dirV2 -->RDX
	; dirR --> R8
	; N --> R9 --> RCX
		.code
SumaVectores PROC
		PUSH RBX
		PUSH RAX
		PUSH R10

		MOV RBX, RCX  ;(Se copia la dirV1 a RBX debido a que el registro contador se ocupará despues) 
		MOV RCX, R9
		MOV R9, RDX
		XOR RDX, RDX  ; RDX <-- 0
		MOV RAX, RCX  ; RAX <-- N
		MOV R10, 8
		DIV R10		; RAX <-- RAX / 8
		MOV RCX, RAX
ET1:
		; Loop
		VMOVUPS YMM0, [RBX]
		VMOVUPS YMM1, [R9]
		VADDPS YMM2, YMM1, YMM0
		VMOVUPS [R8], YMM2
		ADD RBX, 32
		ADD R9, 32
		ADD R8, 32

		LOOP ET1

		;TODO: Falta la parte residuo (RDX) 1 .. 7 valores flotantes 
		; Cada vector contiene 8 valores float32, en este apartado falta 
		; realizar la suma de los valores residuales (RDX contiene el residuo)


		POP R10
		POP RAX
		POP RBX
		RET  ; Regreso de subtunina
SumaVectores ENDP

		END
		