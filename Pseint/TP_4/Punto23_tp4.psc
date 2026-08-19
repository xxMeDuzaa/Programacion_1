Algoritmo sin_titulo
	//Dados 3 números, informarlos en orden creciente
	definir num1, num2, num3 Como Entero
	escribir "ingrese el pimer numero:"
	leer num1
	escribir "ingrese el segundo numero:"
	leer num2
	escribir "ingrese el tercer numero:"
	leer num3
	Si num1<num2 y num1<num3 y num2<num3 Entonces
		mostrar "el orden seria:"
		Mostrar num1,"," num2, "," num3, ","
	SiNo
		Si num2<num1 y num2<num3 y num1<num3 Entonces
			mostrar "el orden seria:"
			mostrar num2, "," num1, "," num3
		SiNo
			Si num1<num2 y num1<num3 y num3<num2 Entonces
				mostrar "el orden seria:"
				mostrar num1, "," num3, "," num2
			SiNo
				Si num2<num1 y num2<num3 y num3<num1 Entonces
					mostrar "el orden seria:"
					mostrar num2, "," num3, "," num1
				SiNo
					Si num3<num1 y num3<num2 y num2<num1 Entonces
						mostrar "el orden seria:"
						mostrar num3, "," num2, "," num1
					SiNo
						mostrar "el orden seria:"
						mostrar num3, "," num1, "," num2
					Fin Si
				Fin Si
			Fin Si
		Fin Si
	Fin Si
FinAlgoritmo
