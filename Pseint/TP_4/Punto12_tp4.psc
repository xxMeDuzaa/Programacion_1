Algoritmo socio_menor
//Se ingresa el nombre, edad y dirección de dos socios, se pide mostrar los datos de socio más joven.	
	definir nombre1, nombre2, nombre3, direc1, direc2, direc3 Como Caracter
	definir edad1, edad2, edad3 Como Entero
	
	escribir "ingresar el nombre del primer socio:"
	leer nombre1
	escribir "ingresar la edad del primer socio:"
	leer edad1
	escribir "ingresar la direccion del primer socio:"
	leer direc1
	escribir "ingresar el nombre del segundo socio:"
	leer nombre2
	escribir "ingresar la edad del segundo socio:"
	leer edad2
	escribir "ingresar la direccion del segundo socio:"
	leer direc2
	escribir "ingresar el nombre del tercer socio:"
	leer nombre3
	escribir "ingresar la edad del tercer socio:"
	leer edad3
	escribir "ingresar la direccion del tercer socio:"
	leer direc3
	
	Si edad1<edad2 y edad1<edad3 Entonces
		mostrar "El socio menor es:"
		mostrar nombre1
		Mostrar edad1
		Mostrar direc1
		
	SiNo
		Si edad2<edad3 y edad2<edad1 Entonces
			mostrar "El socio menor es:"
			mostrar nombre2
			Mostrar edad2
			Mostrar direc2
		SiNo
			mostrar "El socio menor es:"
			mostrar nombre3
			Mostrar edad3
			Mostrar direc3
		Fin Si
	Fin Si
FinAlgoritmo
