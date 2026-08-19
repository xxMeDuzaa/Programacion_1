Algoritmo Sueldo_opera
	//Dadas las horas trabajadas por un operario y el valor de las mismas, determinar que sueldo percibe dicho operario. Se solicita indicar cuanto cobraría si se aplican descuentos del 20%

	Definir Hor_Trab como real
	definir valor_hor Como Real
	definir sueldo Como Real
	definir descue_20 Como Real
	
	Escribir "Ingrese las horas trabajadas:"
	Leer   Hor_Trab
	Escribir "ingrese valor de horas:"
	Leer valor_hor
	sueldo<-Hor_Trab*valor_hor
	Escribir "El sueldo seria de:"
	Mostrar sueldo
	Escribir "incluyendo el 20% de descuento:"
	descue_20<-sueldo-((20*sueldo)/100)
	mostrar descue_20
FinAlgoritmo
