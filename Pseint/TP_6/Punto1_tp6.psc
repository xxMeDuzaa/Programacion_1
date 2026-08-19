SubProceso leer_num (b Por Referencia, h Por Referencia) // por referencia porque se inicializa en cero pero adquiere el valor que ingrese el usuario
	Escribir "Ingrese la base"
	leer b
	escribir "ingrese la altura"
	leer h
FinSubProceso

subproceso geometria (b,h,a Por Referencia)
	a<-b*h
FinSubProceso

Algoritmo principal // cuerpo principal
	//Escribir un procedimiento Geometría tal que dado el alto y ancho de un rectángulo calcule el área.
	definir base, altura, area como real // variables globales
	leer_num(base, altura)
	geometria(base, altura, area)
	mostrar "el valor del area es de: ", area
FinAlgoritmo
