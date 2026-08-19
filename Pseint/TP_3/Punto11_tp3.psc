Algoritmo Porcen_Menor_20
	//De los y las estudiantes de Fundamentos de Programación se desea saber qué
	//porcentaje de personas menores a 20 años se encuentran cursando la materia. El
	//programa debe solicitar al usuario que ingrese la cantidad total de estudiantes menores a 20 años y el total.
	definir estud_total Como Entero
	definir estud_menor20 Como Entero
	definir porcen_menor Como Real
	
	Escribir "Ingrese la cantitad total de estudiantes:"
	leer estud_total
	Escribir "ingrese la cantidad de estudiantes menores de 20 años:"
	leer estud_menor20
	porcen_menor<-(estud_menor20*100)/estud_total
	Escribir "El % de estuantes menores a 20 años es de:"
	mostrar porcen_menor,"%"
FinAlgoritmo
