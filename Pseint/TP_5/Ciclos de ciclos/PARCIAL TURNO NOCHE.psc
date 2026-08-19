SubProceso leer_datos (rs Por Referencia, ciu Por Referencia)
	escribir "ingrese la razon social"
	leer rs
	escribir "ingrese la ciudad"
	leer ciu
FinSubProceso

SubProceso datos_zapas (us Por Referencia, pr Por Referencia, cl Por Referencia)
	escribir "ingrese el uso. (urbano, futbol o hockey)"
	leer us
	escribir "ingrese el precio"
	leer pr
	escribir "ingrese el color"
	leer cl
FinSubProceso

SubProceso puntoa (us, futbol Por Referencia, urbano Por Referencia, hockey Por Referencia, precio Por Referencia)
	Segun us Hacer
		"futbol":
			futbol<-futbol+1
		"urbano":
			urbano<-urbano+1
		"hockey":
			hockey<-hockey+1
	Fin Segun
	
	precio<-precio+pr
FinSubProceso



Algoritmo casa_deporte
	definir i, c_f, c_u, c_h como entero
	Definir elec Como Caracter
	definir razon, ciudad, uso, color como cadena
	definir precio, ac_precio Como Real
	
	Para i<-1 Hasta 3 Con Paso 1 Hacer
		mostrar  "se encuentra en la sucursal ", i
		leer_datos(razon, ciudad)
		
		escribir "quiere ingresar ventas de la sucursal ", i, "? (s o n)"
		leer elec
		Mientras elec="s" Hacer
			datos_zapas(uso, precio, color)
			
			//punto a
			puntoa(uso, c_f, c_u, c_h, ac_precio)
			
			escribir "quiere ingresar ventas de la sucursal ", i, "? (si o no)"
			leer elec
		FinMientras
		
		mostrar "La cantidad de zapar urbanas es de ", c_u
		mostrar "La cantidad de zapar futbol es de ", c_f
		mostrar "La cantidad de zapar hockey es de ", c_h
		
		
	Fin Para
	
	
FinAlgoritmo
//1Se tienen las tres sucursales de una casa de deportes. De cada una se lee: razón social y ciudad de la provincia de 
//Entre Ríos donde se encuentra ubicada. Se desea procesar los datos de las zapatillas/botines que se venden con fines estadísticos. 
//De cada artículo se tiene:
//	- Destino de uso (urbano, futbol o hockey)
//	- Precio de venta
//	- Color que prevalece en el artículo (por ejemplo, rojo) Se pide:

//	A.Determinar por sucursal la cantidad de cada uno de los artículos clasificados por destino de uso y
//	monto que se recaudó por cada concepto.
//	B.Determinar la cantidad de artículos de color negro que se vendieron por cada sucursal y el
//	porcentaje que representa dicho número en el total de artículos (por sucursal y en la empresa).
//	C.Indicar si en la ciudad de Concepción del Uruguay existe una sucursal de la empresa, si es así mostrar
//		cantidad de artículos vendidos y razón social.
//	D.Se pide además mostrar promedio de ventas que tiene la empresa en la provincia de ER.