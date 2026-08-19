Algoritmo sin_titulo
//Desarrollar un algoritmo que una vez leída una Fecha en formato dd/mm/aaaa, indique cual será la fecha un día después.
	definir dia, mes, año, dia2, mes2 Como Entero
	
	ESCRIBIR "Ingrese dia actual:"
	LEER dia
	eSCRIBIR "Ingrese mes actual:"
	LEER mes
	eSCRIBIR "Ingrese año actual:"
	LEER año
	Si dia<31 y mes=1 o mes=3 o mes=5 o mes=7 o mes=8 o mes=10 o mes=12 Entonces
		dia2<-dia+1
		escribir "el dia siguiente seria:"
		mostrar dia2, "/" mes, "/", año
	SiNo
		Si dia<30 y mes=4 o mes=6 o mes=9 o mes=11 Entonces
			dia2<-dia+1
			escribir "el dia siguiente seria:"
			mostrar dia2, "/" mes, "/", año
		SiNo
			Si dia<28 y mes=2 Entonces
				dia2<-dia+1
				escribir "el dia siguiente seria:"
				mostrar dia2, "/" mes, "/", año
			SiNo
				dia2<-dia^0
				mes2<-mes+1
				escribir "el dia siguiente seria:"
				mostrar dia2, "/" mes2, "/", año
			Fin Si
		Fin Si
	Fin Si	
FinAlgoritmo
