Algoritmo descuento_monto
//Calcular el descuento considerando que para un monto mayor de $ 1000.- el descuento
//es del 10%, caso contrario es del 2%. Se pide mostrar monto con descuento incluido	
	definir precio, descu10, desccu02 Como Real
	escribir "ingrese el precio del articulo:"
	leer precio
	Si precio<1000 Entonces
		escribir "El precio aplicando el 2% de descuento es:"
		desccu02<-(98*precio)/100
		mostrar desccu02
	SiNo
		escribir "El precio aplicando el 10% de descuento es:"
		desccu10<-(90*precio)/100
		mostrar desccu10
	Fin Si
FinAlgoritmo
