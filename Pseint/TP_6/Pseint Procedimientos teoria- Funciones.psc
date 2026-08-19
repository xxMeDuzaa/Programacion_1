SubProceso  Leer_Numeros (num1 Por Referencia,num2 Por Referencia,num3 Por Referencia) //
	Escribir "Ingrese el Número 1: "
	Leer num1
	Escribir "Ingrese el Número 2: "
	Leer num2
	Escribir "Ingrese el Número 3: "
	Leer num3
FinSubProceso

Funcion  may<- Mayores(num1, num2, num3, ma Por Referencia)
	si (num1>num2) y (num1>num3)
		may<-num1
	SiNo
		SI (num2>num1) Y(num2>num3)
			may<-num2
		SiNo
			may<-num3
		FinSi
	FinSi
FinFuncion

Funcion  min<- Menores(num1, num2, num3, mi Por Referencia)
	si (num1<num2) y (num1<num3)
		min<-num1
	SiNo
		SI (num2<num1) Y(num2<num3)
			min<-num2
		SiNo
			min<-num3
		FinSi
	FinSi
FinFuncion

SubProceso Mostrar_Mayor_Menor(ma,mi)
	Escribir "El mayor es: ", ma
	Escribir "El menor es: ",mi
FinSubProceso

//PROCEDIMIENTO
Algoritmo ProgramaPrincipal
	definir n1,n2,n3,ma,mi,max,minim como entero // PARAMETROS ACTUALES -- VARIABLES GLOBALES
	n1<-0
	n2<-0
	n3<-0
	Leer_Numeros(n1,n2,n3)
	Max<-Mayores(n1,n2,n3,ma)
	Minim<-Menores(n1,n2,n3,mi)
	Mostrar_Mayor_Menor(Max,Minim)
	Leer_Numeros(n1,n2,n3)
FinAlgoritmo
