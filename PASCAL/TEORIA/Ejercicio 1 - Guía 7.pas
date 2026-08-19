Program Eje1;
Uses crt;

Const
    N=5;

Type
    T_vector=array[1..n] of real;
    subrango=0..N;

Var
    opcion:char;
    Vector_Numeros:T_vector;
    resultado, prod: real;


Procedure Inicializar_Vector(Var V:T_vector);          //Inicializa en el valor neutro cada posición del vector
Var
    j:subrango;
Begin
    For j:= 1 to N do
        V[j]:=0;
End;

Procedure Cargar_Vector(Var V:T_vector);           //Carga el vector elemento a elemento
Var
    j:subrango;
Begin
For j:= 1 to N do
    Begin
          Writeln('Ingrese el valor a cargar: ', j);
          Readln(V[j]);
    End;
End;

Procedure Listar_Vector(Var V:T_vector);    //Muestra por pantalla todos los elementos del vector
Var
j:subrango;
Begin
For j:= 1 to N do
     Writeln('el elemento ',j, '  es  ',V[j]:2:2);
End;

Procedure Sumar_componentes(Var V:T_vector; Var suma:real);    //Muestra por pantalla todos los elementos del vector
Var
j:subrango;
Begin
For j:= 1 to N do
     suma := suma + V[j];
End;

Procedure Prod_componentes(Var V:T_vector; Var prod:real);    //Muestra por pantalla todos los elementos del vector
Var
j:subrango;
Begin
For j:= 1 to N do
     prod := prod * V[j];
End;



begin
CLRSCR;
        resultado := 0;
        writeln('--------Menu Principal---------');
		writeln('-------1-Inicializar--------');
		writeln('-------2-Cargar--------');
		writeln('-------3-Listar--------');
		writeln('-------4-Sumar--------');
        writeln('-------5-producto--------');
        writeln('-------0-Salir--------');
        repeat
        write('ingrese la opcion que desea ejecutar: ');
		readln(opcion);
        case opcion of
	       '1':Inicializar_Vector(Vector_Numeros);
	       '2':Cargar_Vector(Vector_Numeros);
           '3':Listar_Vector(Vector_Numeros);
           '4':
				begin
				Sumar_componentes(Vector_Numeros, resultado);
				writeln('Suma de los elementos: ', resultado:2:2);
                end;
           '5':
				begin
                Prod_componentes(Vector_Numeros, resultado);
				writeln('producto de los elementos: ', resultado:2:2);
				end;
        end;
        until opcion='0';
        clrscr;
        gotoxy(40,20);
        writeln('Gracias por utilizar nuestro sistema');

READKEY;
end.
