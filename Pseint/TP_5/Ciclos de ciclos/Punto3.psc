Algoritmo club
	definir nombre, ciudad, nclub, n_mayor como cadena
	Definir edad, socio, db, dn, dh, c_club, deporte, ac_club, may como entero 
	definir cuota como real
	definir elec, elec2 Como Caracter
	
	may<-0
	c_club<-0
	
	escribir "Desea cargar un club? (S o N):"
	leer elec
	mientras eles="s" Hacer
		escribir "Ingrese el nombre del club"
		leer nclub
		
		c_club<-c_club+1
		
		escribir "Desea cargar un socio? (S o N):"
		leer elec2
		
		socio<-0
		db<-0
		dh<-0
		dn<-0
		
		Mientras elec2="s" Hacer
			socio<-socio+1
			
			escribir "ingrese el nombre"
			leer nombre
			escribir "ingrese la cuota a pagar"
			leer cuota
			escribir "ingrese el deporte (b, n o h)"
			leer deporte
			
			Segun deporte Hacer
				"h":
					dh<-dh+1
				"n":
					dn<-dn+1
				"b": 
					db<-db+1
			FinSegun
			
			si nombre="juan amaro" Entonces
				mostrar "Juan Amaro pertenece al club ", nclub
				mostrar "El deporte que practica es: ",deporte
			FinSi
			
			escribir "Desea cargar un socio? (S o N):"
			leer elec2
		FinMientras
		
		mostrar "la cantidad de socios en el club es de: ", socio
		si c_club>may Entonces
			may<-c_club
			n_mayor<-nclub
		FinSi
		mostrar "La cantidad de socios que practican natacion es de :", dn
		mostrar "la cantidad de socios que practicas hockey es de :", dh
		mostrar "la cantidad de socios que practicas basquet es de :", db
		
		escribir "Quiere ingresas datos? (S o N):"
		leer elec
	FinMientras
	
	mostrar "El club con mayor cantidad de socios es: ",n_mayor
	
FinAlgoritmo
//El Municipio realizó un relevamiento del cual surgen datos de los socios de los clubes deportivos de la ciudad. 
//Los mismos se han registrado en planillas que deben ser procesadas para fines estadísticos. 
//Por cada socio se lee el deporte principal que práctica (básquet, natación, hockey), edad y cuota que abona. Se pide:
//a. Club con más socios.
//b. Total de socios en la ciudad.
//c. Cantidad de socios que practican cada uno de los deportes en la ciudad y por club.
//d. Promedio de cuota abonada por club.
//e. Deporte más practicado por club.
//f. Promedio de edad de los socios que practican natación en la ciudad.
//g. Determinar si Juan Amaro practica deportes, si es así mostrar además cual y en qué club.