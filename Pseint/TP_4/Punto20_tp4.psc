Algoritmo rango_multiplo_3o5
//. Leer un número, si dicho número está comprendido entre 23 y 54, decir si es múltiplo de 3 o de 5.
	definir num1 Como Entero
	
	escribir "ingresar el primer numero:"
	leer num1
	Si 23<=num1 y num1<=54 Entonces
		Si (num1 mod 3)=0 Entonces
			escribir "es multiplo de 3"
		finsi
		Si (num1 mod 5)=0 Entonces
			escribir "es multiplo de 5"
		Fin si
	Fin Si
	
FinAlgoritmo
