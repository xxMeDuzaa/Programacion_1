Algoritmo guarderia
//Se desea gestionar una guardería infantil que tiene 2 locales funcionando. Por cada uno de ellos se ingresan los datos 
//de los estudiantes (no se conoce la cantidad). Los datos a procesar son: nombre, edad y cuota que abona. Se pide:
	//a. Contabilizar y mostrar la cantidad de inscriptos por cada local y en la guardería.
	//b. Indicar si León Rizzo asiste a la guardería, si es así mostrar sus datos.
	//c. Calcular el promedio de cuotas abonadas en la sucursal 1.
	
	definir nombre como cadena
	definir edad, c_ins, inscrip1, inscrip2, i Como Entero
	definir promed, cuota, ac_cuota Como Real
	definir elec Como Caracter
	
	inscrip1<-0
	inscrip2<-0
	c_ins<-0
	ac_cuota<-0
	promedio<-0
	
	Para i<-1 Hasta 2 Con Paso 1 Hacer
		escribir "desea ingresar un alumno?: (S o N) "
		leer elec
		
		mientras elec="s" Hacer
			escribir "Ingrese el nombre y apellido del alumno:"
			leer nombre
			escribir "ingrese la edad:"
			leer edad
			escribir "Ingrese la cuota abonada:"
			leer cuota
			
			si i=1 Entonces
				inscrip1<-inscrip1+1
				ac_cuota<- ac_cuota+cuota
			sino 
				inscrip2<-inscrip2+1
			FinSi
			
			si nombre="Leon Rizzo" Entonces
				mostrar "Leon Rizzo pertenese al local: ", i
				Mostrar "su edad es: ", edad
				Mostrar "la cuota es: ", cuota
			FinSi
			
			escribir "desea ingresar un alumno?: (S o N) "
			leer elec
		FinMientras
		
	Fin Para
	
	mostrar "la cantidad de alumnos en el primer local es de: ", inscrip1
	mostrar "la cantidada de alumnos en el segundo local es de: ", inscrip2
	c_ins<-inscrip1+inscrip2
	mostrar "el total de alumnos en la guarderia es de: ", c_ins
	
	promedio<- ac_cuota/inscrip1
	mostrar "El promedio de las cuotas del primer local es de: ", promedio
	
FinAlgoritmo
