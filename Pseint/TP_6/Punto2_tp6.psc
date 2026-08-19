SubProceso cargar_datos(n1 Por Referencia, n2 Por Referencia)
	mostrar "Ingrese dos numeros"
	leer n1, n2
FinSubProceso

SubProceso suma(n1,n2, res Por Referencia)
	res<-n1+n2
FinSubProceso

Algoritmo suma_num
	definir num1, num2, resultado Como Entero
	cargar_datos(num1,num2)
	suma(num1,num2,resultado)
	mostrar "El total de la suma es: ",resultado
	cargar_datos(num1,num2)
	
FinAlgoritmo
