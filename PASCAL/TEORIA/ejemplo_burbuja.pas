Program Ejemplo_ordenamiento;
Uses crt;

Const           //DEFINICIÓN DE CONSTANTES
    N=10;

Type                 //DEFINICIÓN DE TIPOS DE DATOS DEFINIDOS POR EL USUARIO
    T_vector=array[1..N] of integer;
    subrango=0..N;

Var
    opcion:char;
    Vector_Numeros:T_vector;
    limite:subrango;                 
    
   
Procedure Inicializar_Vector(Var V:T_vector; var lim: subrango);          //Inicializa en el valor neutro cada posición del vector
Var
    j:subrango;
Begin
	lim:=0;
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


Procedure Listar_Vector(Var V:T_vector; lim:subrango); //Muestra por pantalla todos los elementos del vector
Var
j:subrango;
Begin
	For j:= 1 to lim do
		Writeln('el elemento ',j, '  es  ',V[j]);
End;


Procedure Cargar_Vector2(Var V:T_vector;Var lim:subrango); 
//Carga el vector hasta que el usuario desea
Var
aux:integer;
Begin
      write('ingrese el elemento: ');
      readln(aux); // leemos el primer valor para vector
      While ((aux<>0) and (lim<N)) do // Mientras el valor sea distinto a 0 
                                      // y haya lugar en el vector 
      Begin
          inc(lim); // cuento el elemento
          V[lim]:=aux; // Inserto el valor
          write('ingrese el elemento: ');
          readln(aux); // seguimos leyendo
      End;
End;

Procedure Burbuja(Var v:t_vector; lim:subrango);
var i,j,aux: integer;
Begin
	For i:= 1 to lim - 1 do // Recorre el vector hasta la ante última
	begin
		for j:= 1 to lim - i do // Recorre el vector solo en la parte por ordenar
		begin
			if v[j] > v[j+1] then // Comparamo los elementos
			begin
				aux:= v[j]; // Intercambio
				v[j]:=v[j+1];
				v[j+1]:= aux;
			end;
		end;
	end;
end;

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
           '3':Listar_Vector(Vector_Numeros, limite);
           '4':Burbuja(Vector_Numeros, limite);
        end;
        until opcion='0';
        clrscr;
        gotoxy(40,20);
        writeln('Gracias por utilizar nuestro sistema');

READKEY;
end.
