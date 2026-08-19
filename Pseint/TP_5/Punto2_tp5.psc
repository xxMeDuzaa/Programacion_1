Algoritmo suma_producto_entres_20_500
//Calcular la suma y el producto de los números pares comprendidos entre 20 y 500
	definir i como entero 
	definir sumados, multiplicados Como reales
	sumados<-0
	multiplicados<-1
	Para i<-20 Hasta 500 Con Paso 2 Hacer
		sumados<-sumados+i
		multiplicados<-multiplicados*i
	Fin Para
	mostrar "los sumados son:"
	mostrar sumados
	mostrar "los multiplicados son:"
	mostrar multiplicados
FinAlgoritmo
