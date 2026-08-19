Algoritmo promedio_aprobado_desaprobado
//Dadas las 4 notas obtenidas por un alumno, calcular e informar su promedio e informar
//una leyenda que indique si está aprobado o no. La condición de aprobación es obtener un promedio mayor o igual que 4.
	definir not1, not2, not3, not4 Como Entero
	definir promedio como real
	
	escribir "ingrese la primera nota:"
	leer not1
	escribir "ingrese la segunda nota:"
	leer not2
	escribir "ingrese la tercera nota:"
	leer not3
	escribir "ingrese la cuarta nota:"
	leer not4
	promedio<-(not1+not2+not3+not4)/4
	Si promedio>=4 Entonces
		escribir "el promedio es:"
		mostrar promedio
		mostrar "La condicion es aprobada"
	SiNo
		mostrar promedio
		mostrar "La condicion es desaprobado"
	Fin Si
FinAlgoritmo
