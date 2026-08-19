Algoritmo prec_product_inicial_y_final
	//Solicitar al usuario que ingrese el precio de un producto al inicio del año, y el precio del
	//mismo producto transcurrido un determinado tiempo. El usuario debe mostrar cuál fue el
	//porcentaje de aumento que tuvo ese producto en el año.
	Definir prec_inicial, pre_final Como Entero
	
	Escribir "Ingrese el precio del producto inicial"
	Leer prec_inicial
	Escribir "Ingrese el precio del producto final"
	Leer pre_final
	
	porc_aum<-((pre_final-prec_inicial)/prec_inicial)*100
	Escribir "El porcentaje de aumento del producto en el año es de: ", porc_aum "%"

FinAlgoritmo
