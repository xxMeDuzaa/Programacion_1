Program Ejemplo_ordenamiento;
Uses crt;

Const
    N=100;

Type
    T_vector=array[1..N] of integer;
    subrango=0..N;

Var
    opcion:char;
    Vector_Numeros:T_vector;
    limite:subrango;
    texto:string;
    
   
Procedure Inicializar_Vector(Var V:T_vector; var lim: subrango);
Var
    j:subrango;
Begin
	lim:=0;
    For j:= 1 to N do
        V[j]:=0;
End;
Procedure Cargar_Vector2(Var V:T_vector;Var lim:subrango); 
Var
aux:integer;
Begin
      write('ingrese el elemento: ');
      readln(aux);
      While ((aux<>0) and (lim<N)) do
      Begin
          inc(lim);
          V[lim]:=aux;
          write('ingrese el elemento: ');
          readln(aux);
      end;
End;
Procedure mostrar(Var V:T_vector; lim:subrango);
Var
j:subrango;
Begin
	For j:= 1 to lim do
		Writeln('el elemento ',j, '  es  ',V[j]);
End;
Procedure Seleccion(Var v:t_vector; lim:subrango);

begin

end;
procedure menu (tex:string);
begin
CLRSCR;
        writeln('--------Menu Principal---------');
		writeln('-------1-Inicializar--------');
		writeln('-------2-Cargar Completa--------');
		writeln('-------3-Listar--------');
		writeln('-------4-Ordenar--------');
        writeln('-------0-Salir--------');
        repeat
        write('ingrese la opcion que desea ejecutar: ');
		readln(opcion);
        case opcion of
	       '1':Inicializar_Vector(Vector_Numeros, limite);
	       '2':begin
				writeln('El limite antes de la carga:',limite);
				Cargar_Vector2(Vector_Numeros, limite);
				writeln('El limite luego de la carga:', limite);
				end;
           '3':mostrar(Vector_Numeros, limite);
           '4':seleccion(Vector_Numeros, limite);
        end;
        until opcion='0';
        clrscr;
end;



begin
     write('-------------------------------------------------------------------------');
     menu (texto);
READKEY;
end.
