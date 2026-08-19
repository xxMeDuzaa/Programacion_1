Algoritmo Area_perimetro
	//Dado el número matemático PI, se solicita al usuario que ingrese el valor del radio de una circunferencia y calcule y muestre por pantalla el área y perímetro. (área = PI * radio2 perímetro = 2 * PI * radio.
	Definir rad_circ, área, perímetro Como Real
	
	Escribir "Ingrese el valor del radio de la circunferencia"
	Leer rad_circ
	
	área<-PI*rad_circ^2
	Escribir "El valor del área es de: ", área
	
	perímetro<-2*PI*rad_circ
	Escribir "El valor del perímetro es de: ", perímetro
	
FinAlgoritmo
