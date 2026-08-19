Algoritmo nivel_porcentaje
//De una prueba de nivel realizada a un alumno se conoce la cantidad 
//total de preguntas realizadas y la cantidad de respuestas correctas.
//Informar el nivel registrado de acuerdo a la siguiente escala:
	//Muy Bueno si el porcentaje es mayor o igual a 90%
	//Bueno entre 70% y 90%
	//Regular entre 50% y 70%
	//Malo si el porcentaje es menor que 50%	
	definir cant_pregun, cant_correc Como Real
	escribir "ingrese el total de preguntas:"
	leer cant_pregun
	escribir "ingrese la cantidad de preguntas correctas:"
	leer cant_correc
	Si ((cant_correc*100)/cant_pregun)>=90 Entonces
		mostrar " El nivel es Muy Bueno"
		mostrar ((cant_correc*100)/cant_pregun), "%"
	SiNo
		Si ((cant_correc*100)/cant_pregun)<90 y ((cant_correc*100)/cant_pregun)>=70 Entonces
			mostrar "El nivel es Bueno"
			mostrar ((cant_correc*100)/cant_pregun), "%"
		SiNo
			Si ((cant_correc*100)/cant_pregun)<70 y ((cant_correc*100)/cant_pregun)>=50 Entonces
				mostrar "El nivel es Regular"
				mostrar ((cant_correc*100)/cant_pregun), "%"
			SiNo
				mostrar "El nivel es Malo"
				mostrar ((cant_correc*100)/cant_pregun), "%"
			Fin Si
		Fin Si
	Fin Si
FinAlgoritmo
