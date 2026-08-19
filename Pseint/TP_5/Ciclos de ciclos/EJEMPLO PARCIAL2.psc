Algoritmo Facultad
	definir i, j, dni, nota, c_uru, ac_nota, ac_grupo Como Entero
	definir nombre, grupo como cadena
	definir promedio Como Real
	
	c_uru<-0
	ac_nota<-0
	c_grupo<-0
	
	Para I<-1 Hasta 5 Con Paso 1 Hacer
		
		Para j<-1 Hasta 150 Con Paso 1 Hacer
			mostrar "ingrese el nombre:"
			leer nombre
			mostrar "ingrese el DNI:"
			leer dni
			mostrar "ingrese la nota:"
			leer nota
			mostrar "ingrese el grupo sanguineo:"
			leer grupo
			mostrar "ingrese la nacionalidad:"
			leer nacional
			
			si nacional="uruguay" Entonces
				c_uru<-c_uru+1
			FinSi
			
			ac_nota<-ac_nota+nota
			
			si nombre="Juana lopez" y dni=222222222 Entonces
				Mostrar "Juana lopez es alumna de la facultad."
			FinSi
			
			si grupo="a-" Entonces
				c_grupo<- ac_grupo+1
			FinSi
			
		Fin Para
		
		promedio<-ac_nota/150
		Mostrar "El promedio de notas en la carrera " i " es: ", promedio
		ac_nota<-0
		
		Mostrar "la cantidad de alumnos con gropo A- de la carrera ", i, " es: ",c_grupo
		c_grupo<-0
		
	Fin Para
	
	Mostrar "la cantidad de estudiantes de uruguay son: ", c_uru
	
FinAlgoritmo
