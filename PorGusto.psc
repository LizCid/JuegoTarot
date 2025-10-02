// ------------------------- 
// Función para salir de la lectura
// -------------------------
Función resultado <- ProcesarComando(comando Por Valor)
Definir resultado Como Entero
resultado <- 0
Si comando='NO' Entonces
	resultado <- 1 // 0 = continuar, 1 = salir
FinSi
FinFunción

// -------------------------
// Función para validar texto (solo letras, espacios, ñ y tildes)
// -------------------------
Función resultado <- EsTextoValido(txt Por Valor)
Definir i Como Entero
Definir valido Como Lógico
valido <- Verdadero

Si Longitud(txt)=0 Entonces
	valido <- Falso
SiNo
	Para i<-1 Hasta Longitud(txt) Hacer
		Si ((Subcadena(txt,i,i)<'A' O Subcadena(txt,i,i)>'Z') Y (Subcadena(txt,i,i)<'a' O Subcadena(txt,i,i)>'z') Y ( NO (Subcadena(txt,i,i)=' ') Y  NO (Subcadena(txt,i,i)='ñ') Y  NO (Subcadena(txt,i,i)='Ñ') Y  NO (Subcadena(txt,i,i)='á') Y  NO (Subcadena(txt,i,i)='é') Y  NO (Subcadena(txt,i,i)='í') Y  NO (Subcadena(txt,i,i)='ó') Y  NO (Subcadena(txt,i,i)='ú') Y  NO (Subcadena(txt,i,i)='Á') Y  NO (Subcadena(txt,i,i)='É') Y  NO (Subcadena(txt,i,i)='Í') Y  NO (Subcadena(txt,i,i)='Ó') Y  NO (Subcadena(txt,i,i)='Ú'))) Entonces
			valido <- Falso
		FinSi
	FinPara
FinSi

Si valido Entonces
	resultado <- 1
SiNo
	resultado <- 0
FinSi
FinFunción

// -------------------------
// Proceso principal
// -------------------------
Algoritmo TarotInteractivo
	Definir cartas Como Cadena
	Definir nombre, apellido, nombreCompleto, Lectura Como Cadena
	Definir resultado Como Entero
	Definir carta1, carta2, carta3 Como Entero
	Definir opcion Como Cadena
	Dimensionar cartas(44)
	Dimensionar interp(44)
	
	// Inicializamos el mazo con los 22 Arcanos Mayores normales
	cartas[1] <- "[1m[35mEl Loco"                 ; interp[1]  <- "[1m[35mNuevos comienzos, libertad"
    cartas[2] <- "[1m[35mEl Mago"                 ; interp[2]  <- "[1m[35mHabilidad, iniciativa"
    cartas[3] <- "[1m[35mLa Sacerdotisa"          ; interp[3]  <- "[1m[35mIntuición, misterio"
    cartas[4] <- "[1m[35mLa Emperatriz"           ; interp[4]  <- "[1m[35mCreatividad, abundancia"
    cartas[5] <- "[1m[35mEl Emperador"            ; interp[5]  <- "[1m[35mOrden, autoridad"
    cartas[6] <- "[1m[35mEl Sumo Sacerdote"       ; interp[6]  <- "[1m[35mTradición, guía"
    cartas[7] <- "[1m[35mLos Enamorados"          ; interp[7]  <- "[1m[35mDecisiones, unión"
    cartas[8] <- "[1m[35mEl Carro"                ; interp[8]  <- "[1m[35mVictoria, avance"
    cartas[9] <- "[1m[35mLa Justicia"             ; interp[9]  <- "[1m[35mEquilibrio, verdad"
    cartas[10] <- "[1m[35mEl Ermitaño"            ; interp[10] <- "[1m[35mReflexión, búsqueda interior"
    cartas[11] <- "[1m[35mLa Rueda de la Fortuna" ; interp[11] <- "[1m[35mCambio, destino"
    cartas[12] <- "[1m[35mLa Fuerza"              ; interp[12] <- "[1m[35mCoraje, autocontrol"
    cartas[13] <- "[1m[35mEl Colgado"             ; interp[13] <- "[1m[35mPausas, nuevo enfoque"
    cartas[14] <- "[1m[35mLa Muerte"              ; interp[14] <- "[1m[35mTransformación, cierre"
    cartas[15] <- "[1m[35mLa Templanza"           ; interp[15] <- "[1m[35mEquilibrio, paciencia"
    cartas[16] <- "[1m[35mEl Diablo"              ; interp[16] <- "[1m[35mAtaduras, sombra"
    cartas[17] <- "[1m[35mLa Torre"               ; interp[17] <- "[1m[35mRuina repentina, revelación"
    cartas[18] <- "[1m[35mLa Estrella"            ; interp[18] <- "[1m[35mEsperanza, inspiración"
    cartas[19] <- "[1m[35mLa Luna"                ; interp[19] <- "[1m[35mIncertidumbre, subconsciente"
    cartas[20] <- "[1m[35mEl Sol"                 ; interp[20] <- "[1m[35mÉxito, claridad"
    cartas[21] <- "[1m[35mEl Juicio"              ; interp[21] <- "[1m[35mRenovación, llamado"
    cartas[22] <- "[1m[35mEl Mundo"               ; interp[22] <- "[1m[35mCulminación, logro"
	
	// Ahora añadimos los 22 Arcanos invertidos
	cartas[23] <- "[1m[35mEl Loco (invertido)"            ; interp[23] <- "[1m[35mInmadurez, imprudencia"
	cartas[24] <- "[1m[35mEl Mago (invertido)"            ; interp[24] <- "[1m[35mManipulación, engaño"
	cartas[25] <- "[1m[35mLa Sacerdotisa (invertido)"     ; interp[25] <- "[1m[35mSecretos, bloqueo intuitivo"
	cartas[26] <- "[1m[35mLa Emperatriz (invertido)"      ; interp[26] <- "[1m[35mEsterilidad, bloqueo creativo"
	cartas[27] <- "[1m[35mEl Emperador (invertido)"       ; interp[27] <- "[1m[35mTiranía, exceso de control"
	cartas[28] <- "[1m[35mEl Sumo Sacerdote (invertido)"  ; interp[28] <- "[1m[35mDogmatismo, rebelión"
	cartas[29] <- "[1m[35mLos Enamorados (invertido)"     ; interp[29] <- "[1m[35mConfusión, malas decisiones"
	cartas[30] <- "[1m[35mEl Carro (invertido)"           ; interp[30] <- "[1m[35mFalta de control, estancamiento"
	cartas[31] <- "[1m[35mLa Justicia (invertido)"        ; interp[31] <- "[1m[35mInjusticia, engaños"
	cartas[32] <- "[1m[35mEl Ermitaño (invertido)"        ; interp[32] <- "[1m[35mAislamiento, soledad extrema"
	cartas[33] <- "[1m[35mLa Rueda de la Fortuna (inv.)"  ; interp[33] <- "[1m[35mMala suerte, resistirse al cambio"
	cartas[34] <- "[1m[35mLa Fuerza (invertido)"          ; interp[34] <- "[1m[35mDebilidad, inseguridad"
	cartas[35] <- "[1m[35mEl Colgado (invertido)"         ; interp[35] <- "[1m[35mEstancamiento, sacrificio inútil"
	cartas[36] <- "[1m[35mLa Muerte (invertido)"          ; interp[36] <- "[1m[35mResistencia al cambio"
	cartas[37] <- "[1m[35mLa Templanza (invertido)"       ; interp[37] <- "[1m[35mExcesos, falta de armonía"
	cartas[38] <- "[1m[35mEl Diablo (invertido)"          ; interp[38] <- "[1m[35mLiberación, romper cadenas"
	cartas[39] <- "[1m[35mLa Torre (invertido)"           ; interp[39] <- "[1m[35mResistirse al cambio"
	cartas[40] <- "[1m[35mLa Estrella (invertido)"        ; interp[40] <- "[1m[35mDesesperanza, pesimismo"
	cartas[41] <- "[1m[35mLa Luna (invertido)"            ; interp[41] <- "[1m[35mRevelación, claridad"
	cartas[42] <- "[1m[35mEl Sol (invertido)"             ; interp[42] <- "[1m[35mRetrasos, arrogancia"
	cartas[43] <- "[1m[35mEl Juicio (invertido)"          ; interp[43] <- "[1m[35mNegación, autoengaño"
	cartas[44] <- "[1m[35mEl Mundo (invertido)"           ; interp[44] <- "[1m[35mIncompletitud, metas no alcanzadas"
	
	resultado <- 0
	
	Escribir "[1m[36mBienvenido al tarot JB del presente, pasado y futuro"
	Escribir "[1m[31mAdvertencia: este tarot es solo un juego, cualquier parecido a la realidad es coincidencia."
	
	Mientras resultado=0 Hacer
		Escribir '[1m[36m¿Deseas una lectura de tarot? (SI / NO)'
		Leer opcion
		resultado <- ProcesarComando(MAYUSCULAS(opcion))
		
		Si resultado=0 Entonces
			Si MAYUSCULAS(opcion)='SI' Entonces
				
				// Pedir tipo de lectura y validar
				Repetir
					Escribir '[1m[36mIngresa tipo de lectura:'
					Leer Lectura
					Si EsTextoValido(Lectura)=0 Entonces
						Escribir '[1m[31mError: tipo de lectura inválido. Solo letras y espacios.'
					FinSi
				Hasta Que EsTextoValido(Lectura)=1
				
				// Pedir nombre y validar
				Repetir
					Escribir '[1m[36mIngresa tu nombre:'
					Leer nombre
					Si EsTextoValido(nombre)=0 Entonces
						Escribir '[1m[31mError: nombre inválido. Solo letras y espacios.'
					FinSi
				Hasta Que EsTextoValido(nombre)=1
				
				// Pedir apellido y validar
				Repetir
					Escribir '[1m[36mIngresa tu apellido:'
					Leer apellido
					Si EsTextoValido(apellido)=0 Entonces
						Escribir '[1m[31mError: apellido inválido. Solo letras y espacios.'
					FinSi
				Hasta Que EsTextoValido(apellido)=1
				
				nombreCompleto <- nombre+' '+apellido
				
				// Selección de cartas ahora entre 44
				carta1 <- Aleatorio(1,44)
				Repetir
					carta2 <- Aleatorio(1,44)
				Hasta Que carta2<>carta1
				Repetir
					carta3 <- Aleatorio(1,44)
				Hasta Que (carta3<>carta1) Y (carta3<>carta2)
				
				// Mostrar lectura
				Escribir "[1m[36mLa lectura para ",nombreCompleto,"[1m[36m sobre ",Lectura, "[1m[36m es:"
				Escribir "[1m[36mPasado:   ", cartas[carta1]
				Escribir "[1m[36m  Interpretación: ", interp[carta1]
				Escribir "[1m[36mPresente: ", cartas[carta2]
				Escribir "[1m[36m  Interpretación: ", interp[carta2]
				Escribir "[1m[36mFuturo:   ", cartas[carta3]
				Escribir "[1m[36m  Interpretación: ", interp[carta3]
				Escribir "[1m[31mSi no deseeas otra lectura escribe salir "
				Escribir "[1m[31m o escribe el nuevo nombre:"	
				
			SiNo
				Escribir '[1m[31mOpción no válida. Escribe SI o NO.'
			FinSi
		FinSi
	FinMientras
	Escribir '[1m[37mGracias por consultar el Tarot JB. Hasta pronto.'
FinAlgoritmo
