Algoritmo empresa
	definir id, i, j, edad, dni, ac_edad, Cont_gerente, cont_sueldo Como Entero
	definir nombre, puesto Como cadena
	definir sueldo, promedio_edad como real
	
	ac_edad<-0
	Cont_gerente<-0
	cont_sueldo<-0
	
	Para i<-1 Hasta 3 Con Paso 1 Hacer
		escribir "mostrar el ID:"
		leer id
		
		Para j<-1 Hasta 2 Con Paso 1 Hacer
			Mostrar "ingrese el nombre del empleado:"
			leer nombre
			Mostrar "ingrese la edad del empleado:"
			leer edad
			Mostrar "ingrese el DNI del empleado:"
			leer dni
			Mostrar "ingrese el sueldo del empleado:"
			leer sueldo
			Mostrar "ingrese el puesto del empleado:"
			leer puesto
			
			ac_edad<- ac_edad+edad
			
			Si dni=555555555 Entonces
				mostrar "El empleado con DNI 555.555.555 pertenece a la empresa"
			Fin Si
			
			Si puesto="gerente" Entonces
				Cont_gerente<-Cont_gerente+1
			Fin Si
			
			Si sueldo>80000 Entonces
				cont_sueldo<-cont_sueldo+1
			Fin Si
		Fin Para
		
		promedio_edad<-ac_edad/2
		mostrar "el promedio de la edad de la sucursal ", i " es:", promedio_edad
		promedio_edad<-0
		ac_edad<-0
		
		Mostrar "la contidad de empleados con suledos mayores a 80.000 son: " cont_sueldo
		cont_sueldo<-0
		
	Fin Para
	Mostrar "En la empresa hay ", Cont_gerente, " gerentes."
	
FinAlgoritmo
