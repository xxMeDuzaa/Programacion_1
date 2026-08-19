Algoritmo ingresantes_facu	
	DEFINIR s Como Caracter
	definir nombre, carre, proce, m_secu como cadena
	definir s1, s2, s3, c_proce, total_s, c_mate1, c_mate2, c_mate3 Como Entero
	definir porcen Como Real
	
	s1<-0
	s2<-0
	s3<-0
	c_proce<-0
	total_s<-0
	c_mate1<-0
	c_mate2<-0
	c_mate3<-0
	
	escribir "Ingrese a que sede pertenece el alumno: (A, B o C)"
	LEER s
	
	mientras (s="a") o (s="b") o (s="c") Hacer
		
		segun s Hacer
			"a":
				escribir "ingrese el nombre del alumno:"
				leer nombre
				escribir "Ingrese la carrera:"
				leer carre
				escribir "Ingrese Provincia de procedencia:"
				leer proce
				escribir "ingrese materias adeudadas del secundario:"
				leer m_secu
				
				s1<-s1+1
				
				si proce="entre rios" Entonces
					c_proce<-c_proce+1
					
				FinSi
				
				si m_secu="si" Entonces
					c_mate1<-c_mate1+1
				FinSi
				
				si nombre="mariana moreno" Entonces
					Mostrar "Mariana Moreno pertecene a la facultad, en la sede A"
				FinSi
				
				
			"b":
				escribir "ingrese el nombre del alumno:"
				leer nombre
				escribir "Ingrese la carrera:"
				leer carre
				escribir "Ingrese lugar de procedencia:"
				leer proce
				escribir "ingrese materias adeudadas del secundario:"
				leer m_secu
				
				s2<-s2+1
				
				si proce="entre rios" Entonces
					c_proce<-c_proce+1
					
				FinSi
				
				si m_secu="si" Entonces
					c_mate2<-c_mate2+1
				FinSi
				
				si nombre="mariana moreno" Entonces
					Mostrar "Mariana Moreno pertecene a la facultad, en la sede B"
				FinSi
				
			"c": 
				escribir "ingrese el nombre del alumno:"
				leer nombre
				escribir "Ingrese la carrera:"
				leer carre
				escribir "Ingrese lugar de procedencia:"
				leer proce
				escribir "ingrese materias adeudadas del secundario:"
				leer m_secu
				
				s3<-s3+1
				
				si proce="entre rios" Entonces
					c_proce<-c_proce+1
					
				FinSi
				
				si m_secu="si" Entonces
					c_mate3<-c_mate3+1
				FinSi
				
				si nombre="mariana moreno" Entonces
					Mostrar "Mariana Moreno pertecene a la facultad, en la sede C"
				FinSi
				
		FinSegun
		
		escribir "Ingrese a que sede pertenece el alumno: (A, B o C)"
		LEER s
	fin mientras
	
	mostrar "la cantidad de aspirantes en sede A es de: ", s1
	mostrar "la cantidad de aspirantes en sede B es de: ", s2
	mostrar "la cantidad de aspirantes en sede C es de: ", s3
	
	total_s<-(s1+s2+s3)
	mostrar "El total de asperantes en la facultad es de: ", total_s
	
	porcen<-(c_proce*100)/total_s
	mostrar "El porcentaje de aspirantes de entre rios es de: ", porcen, "%"
	
	si c_mate1>c_mate2 y c_mate1>c_mate3 Entonces
		mostrar "La sede con mas alumnos adeudantes de materias es la A"
	SiNo
		si c_mate2>c_mate3  Entonces
			mostrar "La sede con mas alumnos adeudantes de materias es la B"
		SiNo
			SI c_mate3>c_mate2 y c_mate3>c_mate1 Entonces
				MOSTRAR "La sede con mas alumnos adeudantes de materias es la C"
			FinSi
		FinSi
	FinSi
	
FinAlgoritmo
//Se tienen los ingresantes a una Facultad, de cada uno se lee la carrera que estudia, sede seleccionada 
//para cursar (A, B o C), lugar de procedencia y si adeuda materias de secundario. Se pide:
//a. Procesar los datos, los mismos NO están ordenados por sede.
//b. Mostrar la cantidad de aspirantes por sede y en la Facultad.
//c. Calcular el porcentaje de aspirantes de la provincia de Entre Ríos.
//d. Determinar en cual sede cursan más alumnos con materias previas del secundario.
//e. Indicar si la estudiante Mariana Moreno estudia en la Facultad, si es así mostrar en cual sede.