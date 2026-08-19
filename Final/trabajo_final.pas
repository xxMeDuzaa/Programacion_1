program trabajo_final;
uses crt, tp_archivo_final;
const
     ruta='cordinador.dat';
Var
	archivo_c: fichero_c;
	opcion: char;


BEGIN
     repeat
     clrscr;
     textcolor(LightBlue);
     writeln ('Bienvenido a nuestro programa');
     mostrar_menu;
     textcolor (Yellow);
     write('Seleccione una opcion: ');
     readln(opcion);
		case opcion of
			'1':crear_archivo(archivo_c, ruta);
			'2':
                begin
                    textcolor(LightGreen);
                    agregar_persona(archivo_c, ruta);
                end;
			'3':
                begin
                     textcolor (LightCyan);
                     mostrar_personas(archivo_c, ruta);
                end;
			'4':burbuja_nombre(archivo_c, ruta);
			'5':
                begin
                     textcolor (LightRed);
                     buscar_persona(archivo_c, ruta);
                 end;
		end;
	until opcion = '0';
       textcolor (White);
       textcolor(LightMagenta);
       writeln('********************************************');
       writeln('*   Gracias por usar nuestro programa :)   *');
       writeln('********************************************');
       writeln ('Alumnas: Colazo, Ana lucia, Mas Duarte, Maria melina');
       writeln ('UADER - Fcyt');
readkey;
END.
