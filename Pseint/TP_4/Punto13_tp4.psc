Algoritmo numero_armstrong
//Escriba un programa que permita el ingreso de un número de tres dígitos y determine si
//es un número Armstrong (ej. 153, 371). Como el número que se ingresa posee 3 dígitos,
//la suma de cada uno de sus dígitos elevado a 3 debe ser igual al número.
	definir valor1 Como entero
	Definir valor2 Como Entero
	definir valor3 Como Entero
	
	escribir "ingrese elvalor del primer digito:"
	leer valor1
	escribir "ingrese elvalor del segundo digito:"
	leer valor2
	escribir "ingrese elvalor del tercer digito:"
	leer valor3
	
	Si (valor1^3+valor2^3+valor3^3)= (valor1*100)+(valor2*10)+valor3 Entonces
		escribir "Es un numero armstrong"
	Fin Si
	
FinAlgoritmo
