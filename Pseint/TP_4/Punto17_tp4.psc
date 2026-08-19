Algoritmo dias_mes
//Escribir un algoritmo en el que se introduzca el número de un mes (1 a 12) y visualice el
//Nº de días de ese mes. (no considerar año bisiesto)
	definir mes Como Entero
	escribir "ingrese el mes:"
	leer mes
	Si mes=1 o mes=3 o mes=5 o mes=7 o mes=8 o mes=10 o mes=12 Entonces
		escribir "este mes tiene los siguientes dias:"
		mostrar "1-2-3-4-5-6-7-8-9-10-11-12-13-14-15-16-17-18-19-20-21-22-23-24-25-26-27-28-29-30-31"
	SiNo
		Si mes=4 o mes=6 o mes=9 o mes=11 Entonces
			escribir "este mes tiene los siguientes dias:"
			mostrar "1-2-3-4-5-6-7-8-9-10-11-12-13-14-15-16-17-18-19-20-21-22-23-24-25-26-27-28-29-30"
		SiNo
			escribir "este mes tiene los siguientes dias:"
			mostrar "1-2-3-4-5-6-7-8-9-10-11-12-13-14-15-16-17-18-19-20-21-22-23-24-25-26-27-28"
		Fin Si
	Fin Si
FinAlgoritmo
