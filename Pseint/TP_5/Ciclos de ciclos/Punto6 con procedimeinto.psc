SubProceso promedio_edad (acum_e, cant_client, prom Por Referencia)
		prom<-acum_e/cant_client
FinSubProceso

Funcion porcen<-puntod(cant_client, cs)
	Definir porcen Como Real
	porcen<-cs/cant_client
FinFuncion

Algoritmo gimnasio
	definir nom_apel, salud, n_buscado como cadena
	definir cuota, ac_cuota, t_cuota, ac_edad, promedio Como Real
	definir edad, i, c_salud, c_clientes, t_edad como entero
	definir elec Como Caracter
	
	escribir "Ingrese nombre y apellido de la persona que quiere buscar:"
	leer n_buscado
	
	Para i<-1 Hasta 3 Con Paso 1 Hacer
		mostrar "SE ENCUENTRA EN LA SUCURSAL ", i
		escribir "Quiere ingresar datos: (S o N)"
		leer elec
		
		mientras elec="s" Hacer
			escribir "Ingresar nombre y apellido"
			leer nom_apel
			escribir "Ingrese la edad de la persona"
			leer edad
			Escribir "Presenta problemas de salud"
			leer salud
			escribir "Ingresar la cuota que abona"
			leer cuota
			
			//punto b 
			si n_buscado=nom_apel Entonces
				mostrar nom_apel, "Pertenece a la cusursal ", i
				mostrar "su edad es de: ", edad
				mostrar salud
				mostrar "La cuota que abona es de: ", cuota
			FinSi
			
			//punto c
			t_cuota<-t_cuota+cuota
			
			si i=3 Entonces
				ac_cuota<-ac_cuota+cuota
			FinSi
			
			//punto d
			c_clientes<-c_clientes+1
			si salud<>"" Entonces
				c_salud<-c_salud+1
			FinSi
			
			// punto e
			ac_edad<-ac_edad+edad
			
			//listado punto a
			mostrar "Nombre: ", nom_apel
			mostrar "su edad es de: ", edad
			mostrar "Salud: ", salud
			mostrar "La cuota que abona es de: ", cuota
			
			escribir "Quiere ingresar datos: (S o N)"
			leer elec
		FinMientras
		
		
	Fin Para
	
	//punto c
	mostrar "El % de cuotas de la sucursal 3 es de ", ((c_cuota*100)/t_cuota), " %"
	//punto d
	porcentaje<-puntod(c_clientes, c_salud)
	mostrar "El % de clientes con problemas de salud es de: ", porcentaje
	Mostrar "La cantidad de personas que tienen problemas de salud son: ", c_salud
	//punto e
	promedio_edad(ac_edad, c_clientes, promedio)
	mostrar "El promedio de edad del ginmasio es de: ", promedio
	
	
FinAlgoritmo
//Se necesita sistematizar los datos de un gimnasio, el mismo tiene tres sucursales en la ciudad, por cada cliente se procesa, apellido y nombre, 
//si tiene problemas de salud (Cadena), cuota que abona y edad Se pide:
//A. Listado de cada sucursal con todos los datos.
//B. Indicar si un cliente ingresado previamente es cliente del gimnasio, si es así mostrar sus datos.
//C. Calcule el porcentaje que representa el total recaudado en la sucursal 3 en el total.
//D. Cantidad de personas que tienen problemas de salud y calcular el porcentaje que representan en el total de clientes.
//E. Promedio de edad de las personas que asisten al gimnasio.