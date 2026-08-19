Algoritmo legado
//Un millonario excéntrico tenía tres hijos: Carlos, José y Marta. Al morir dejó el siguiente
//legado: A José le dejó 4/3 de lo que le dejó a Carlos. A Carlos le dejó 1/3 de su fortuna.
//A Marta le dejo la mitad de lo que le dejó a José. Preparar un algoritmo para darle la
//suma a repartir e imprima cuanto le tocó a cada uno.
	Definir carlos Como Real
	definir jose como real
	definir marta Como real
	definir fortuna Como real
	
	Escribir "Ingresar el valor de la fortuna"
	Leer fortuna
	//asignar el valor a cada heredero
	carlos<-fortuna/3
	jose<-carlos*(4/3)
	marta<-jose/2
	
	Escribir "La suma de la herencia que le tocó a Carlos es de: "
	mostrar carlos
	Escribir "La suma de la herencia que le tocó a Jose es de: "
	mostrar jose
	Escribir "La suma de la herencia que le tocó a Marta es de: "
	mostrar marta

FinAlgoritmo
