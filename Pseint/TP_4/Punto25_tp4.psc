Algoritmo produc_menos_mas_vendido
//Se realiza una encuesta de aceptación de tres productos (se ingresa el porcentaje de cada uno) y quiero determinar cuál
//de ellos es el menos aceptado y el más aceptado. Imprimir un mensaje indicando el nombre de los productos y sus porcentajes
	definir produc1, produc2, produc3 Como Real
	definir nom1, nom2, nom3 como cadena
	
	escribir "ingrese el nombre del primer producto:"
	leer nom1
	escribir "ingrese el porcentaje del primer producto:"
	leer produc1
	escribir "ingrese el nombre del segundo producto:"
	leer nom2
	escribir "ingrese el porcentaje del segundo producto:"
	leer produc2
	escribir "ingrese el nombre del tercer producto:"
	leer nom3
	escribir "ingrese el porcentaje del tercer producto:"
	leer produc3
	
	Si produc1<produc2 y produc1<produc3 y produc2<produc3 Entonces
		mostrar "el articulo menos aceptado es:", nom1, "(" produc1, "%)"
		Mostrar "el articulo mas aceptado es:", nom3, "(" produc3, "%)"
	SiNo
		Si produc2<produc1 y produc2<produc3 y produc1<produc3 Entonces
			mostrar "el articulo menos aceptado es:", nom2, "(" produc2, "%)"
			Mostrar "el articulo mas aceptado es:", nom3, "(" produc3, "%)"
		SiNo
			Si produc1<produc2 y produc1<produc3 y produc3<produc2 Entonces
				mostrar "el articulo menos aceptado es:", nom1, "(" produc1, "%)"
				Mostrar "el articulo mas aceptado es:", nom2, "(" produc2, "%)"
			SiNo
				Si produc2<produc1 y produc2<produc3 y produc3<produc1 Entonces
					mostrar "el articulo menos aceptado es:", nom2, "(" produc2, "%)"
					Mostrar "el articulo mas aceptado es:", nom1, "(" produc1, "%)"
				SiNo
					Si produc3<produc1 y produc3<produc2 y produc2<produc1 Entonces
						mostrar "el articulo menos aceptado es:", nom3, "(" produc3, "%)"
						Mostrar "el articulo mas aceptado es:", nom1, "(" produc1, "%)"
					SiNo
						mostrar "el articulo menos aceptado es:", nom3, "(" produc3, "%)"
						Mostrar "el articulo mas aceptado es:", nom2, "(" produc2, "%)"
					Fin Si
				Fin Si
			Fin Si
		Fin Si
	Fin Si
	
FinAlgoritmo
