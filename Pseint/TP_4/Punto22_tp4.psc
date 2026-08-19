Algoritmo tarifa_taxi
//La tarifa de un TAXI en Europa es la siguiente:- Una cantidad fija de 20 euros, sino se sobrepasan los 30 km.
//- Para más de 30 km, se considerarán los siguientes supuestos:
//Si no se sobrepasan los 100 km, 1 euro por km, que exceda de los 30, además de los 20 euros.
	//Si sobrepasa los 100 km, 0,50 céntimos por km que exceda de los 100, 1 euro por km desde los 30 a los 100 y los 20 euros. 
	//Diseñar un programa que pida los kilómetros recorridos y calcule el total a pagar según la tarifa anterior.
	definir precio1, precio2, km Como Real
	escribir "ingrese los Km recorridos:"
	leer km
	Si km<=30 Entonces
		mostrar "la tarifa seria de 20 euros"
	SiNo
		Si km>30 y km<=100 Entonces
			precio1<-((km-30)*1)+20
			mostrar "la tarifa seria de:"
			mostrar "$" precio1
		SiNo
			precio2<-(((km-30)*1)+(km-100)*0.50)+20
			mostrar "la tarifa seria de:"
			mostrar "$" precio2
		Fin Si
	Fin Si
FinAlgoritmo
