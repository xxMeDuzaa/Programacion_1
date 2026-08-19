Algoritmo cat_alumnos
	//Diseñe un algoritmo que determine el porcentaje de: Alumnos promocionados, Alumnos regularizados, Alumnos desaprobados y Alumnos libres, teniendo como datos cantidad de alumnos que cumplen con cada condición.
	Definir al_prom, al_reg, al_des, al_lib, cant_total Como Entero

	Escribir "Ingrese la cantidad total de alumnos"
	Leer cant_total
	Escribir "Ingrese la cantidad de alumnos promocionados"
	Leer al_prom
	Escribir "Ingrese la cantidad de alumnos regularizados"
	Leer al_reg
	Escribir "Ingrese la cantidad de alumnos desaprobados"
	Leer al_des
	Escribir "Ingrese la cantidad de alumnos libres"
	Leer al_lib
	
	al_prom_porc<-(al_prom*100)/cant_total
	Escribir "El porcentaje de la cantidad de alumnos promocionados es de: ", al_prom_porc "%"
	
	al_reg_porc<-(al_reg*100)/cant_total
	Escribir "El porcentaje de la cantidad de alumnos regularizados es de: ", al_reg_porc "%"
	
	al_des_porc<-(al_des*100)/cant_total
	Escribir "El porcentaje de la cantidad de alumnos desaprobados es de: ", al_des_porc "%"
	
	al_lib_porc<-(al_lib*100)/cant_total
	Escribir "El porcentaje de la cantidad de alumnos libres es de: ", al_lib_porc "%"

	
FinAlgoritmo
