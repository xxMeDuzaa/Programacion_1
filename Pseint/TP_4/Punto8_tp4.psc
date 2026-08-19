Algoritmo numero_mayor
//Dados tres números enteros positivos, determinar cuál es el mayor
	definir num1 Como Real
	definir num2 Como Real
	definir num3 Como Real
	
	escribir "ingresar el primer numero:"
	leer num1
	escribir "ingresar el segundo numero:"
	leer num2
	escribir "ingresar el tercer numero:"
	leer num3
	Si num1>num2 y num1>num3 Entonces
		escribir "el primer número es el mayor"
	SiNo
		Si num2>num3 y num2>num1 Entonces
			escribir "el segundo número es el mayor"
		SiNo
			Escribir "el tercer número es el mayor"
		Fin Si
	Fin Si
	
FinAlgoritmo
