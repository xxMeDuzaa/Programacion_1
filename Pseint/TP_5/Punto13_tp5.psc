Algoritmo fabrica
//En una fábrica hay 4.000 obreros distribuidos en cinco secciones. Se requiere
//determinar cuántos obreros hay y el promedio de edad de los mismos por cada sección.
//Asumir que se tiene como entrada los siguientes datos para cada obrero: Nº de empleado, sección a la que pertenece y edad
	definir i, n, s, s1, s2, s3, s4, s5, edad como enteros
	definir promedio, p1, p2, p3, p4, p5 como real
	i<-0
	n<-0
	s<-0
	s1<-0
	s2<-0
	s3<-0
	s4<-0
	s5<-0
	promedio<-0
	p1<-0
	p2<-0
	p3<-0
	p4<-0
	p5<-0
	edad<-0
	Para i<-1 Hasta 4000 Con Paso 1 Hacer
		escribir "ingrese la seccion a la que pertenece:"
		leer s
		escribir "ingrese la edad del empleado:"
		leer edad
		Segun s Hacer
			1:
				s1<-s1+1
				p1<-p1+edad
			2:
				s2<-s2+1
				p2<-p2+edad
			3:
				s3<-s3+1
				p3<-p3+edad
			4: 
				s4<-s4+1
				p4<-p4+edad
			5:
				s5<-s5+1
				p5<-p5+edad
		Fin Segun
	Fin Para
	
	escribir "los ebreros de la seccion 1:", s1
	escribir "el promedio de la edad de la seccion 1 es:", p1/s1
	escribir "los ebreros de la seccion 2:", s2
	escribir "el promedio de la edad de la seccion 2 es:", p2/s2
	escribir "los ebreros de la seccion 3:", s3
	escribir "el promedio de la edad de la seccion 3 es:", p3/s3
	escribir "los ebreros de la seccion 4:", s4
	escribir "el promedio de la edad de la seccion 4 es:", p4/s4
	escribir "los ebreros de la seccion 5:", s5
	escribir "el promedio de la edad de la seccion 5 es:", p5/s5
FinAlgoritmo
