Algoritmo area_cuadrado
	//Hallar el área de un cuadrado, cuyos lados tienen la longitud de la hipotenusa de un triángulo rectángulo y cuyos catetos son dados
	Definir cat1, cat2 Como Real
	Escribir "Ingrese el valor del cateto 1"
	Leer cat1
	Escribir "Ingrese el valor del cateto 2"
	Leer cat2
	//fórmnula hipotenusa de un triángulo rectángulo
	hip_triang_rect= raiz(cat1^2+cat2^2)
	//fórmula área de un cuadrado
	área<-hip_triang_rect*hip_triang_rect
	Escribir "El área del cuadrado es de: ", área
FinAlgoritmo
