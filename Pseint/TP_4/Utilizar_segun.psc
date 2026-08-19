Algoritmo utilizar_segun
	definir num1, num2 Como Real
	definir op Como Caracter
	escribir "ingrese el operador:"
	leer op
	escribir "ingrese el primer numero:"
	leer num1
	escribir "ingrese el segundo numero:"
	leer num2
	Segun op Hacer
		"+":
			mostrar num1+num2
		"-":
			mostrar num1-num2
		"*":
			mostrar num1*num2
			
		De Otro Modo:
			mostrar "no se puede calcular"
	Fin Segun
FinAlgoritmo

