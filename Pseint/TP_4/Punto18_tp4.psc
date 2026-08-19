Algoritmo calculadora
//Emular una calculadora en la cual se ingresan 2 números y el operador (*, /, +, -) e imprime el resultado.
	definir num1, num2 Como Entero
	definir opera Como Caracter
	Escribir "ingrese el primer valor:"
	leer num1
	Escribir "ingrese la operacion:"
	leer opera
	escribir "ingrese el segundo valor:"
	leer num2
	Si opera="+" Entonces
		escribir "la suma de los valores es:"
		suma<-num1+num2
		mostrar suma
	SiNo
		Si opera="-" Entonces
			escribir "la resta de los valores es:"
			resta<-num1-num2
			mostrar resta
		SiNo
			Si opera="*" Entonces
				escribir "el producto de los valores es:"
				multi<-num1*num2
				mostrar multi
			SiNo
				escribir "la divicion entre los valores es:"
				divi<-num1/num2
				mostrar divi
			Fin Si
		Fin Si
	Fin Si
FinAlgoritmo
