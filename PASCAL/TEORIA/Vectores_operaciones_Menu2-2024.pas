Program Vectores;
Uses CRT;

Const           //DEFINICIÓN DE CONSTANTES
N=5;

Type                 //DEFINICIÓN DE TIPOS DE DATOS DEFINIDOS POR EL USUARIO
T_vector=array[1..n] of integer;
T_vector2=array[1..n] of integer;
subrango=0..N;

Var
opcion:char;
i,limite:subrango;          //subrango
Vector_Numeros:T_vector;
Auxiliar:T_vector2;

Procedure Inicializar_Vector(Var V:T_vector);          //Inicializa en el valor neutro cada posición del vector
Var
j:subrango;
Begin
For j:= 1 to N do
    V[j]:=0;
End;
Procedure Inicializar_Vector2(Var V:T_vector;Var lim:subrango);          //Inicializa en el valor neutro cada posición del vector  y el LIMITE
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

Procedure Cargar_Vector2(Var V:T_vector;Var lim:subrango);           //Carga el vector hasta que el usuario desea
Var
aux:integer;
Begin
      write('ingrese el elemento');
      readln(aux);
      While ((aux<>0) and (lim<N)) do
      Begin
          inc(lim);
          V[lim]:=aux;
          write('ingrese el elemento: ');
          readln(aux);
      End;
End;

Procedure Listar_Vector(Var V:T_vector;lim:subrango);    //Muestra por pantalla todos los elementos del vector
Var
j:subrango;
Begin
For j:= 1 to lim do
     Writeln('el elemento ',j, '  es  ',V[j]);
End;

Procedure Copiar_Vector1(Var V, Aux:T_vector);            //Copia los elementos del Vector V en Aux, elemento a elemento
Var
j:subrango;

Begin
For j:= 1 to N do
     AUX[J]:=V[j];
End;

Procedure Copiar_Vector2(Var V, Aux:T_vector);        //Copia el Vector V en Aux (PARA ESTO LOS VECTORES DEBEN ESTAR DEFINIDOS EXACTAMENTE DEL MISMO TIPO)
Begin
     AUX:=V;
End;


begin
CLRSCR;

        writeln('--------Menu Principal---------');
		writeln('-------1-Inicializar--------');
		writeln('-------2-Cargar--------');
		writeln('-------3-Listar--------');
        writeln('-------0-Salir--------');
        repeat
        write('ingrese la opcion que desea ejecutar: ');
		readln(opcion);
        case opcion of
	       '1':Inicializar_Vector2(Vector_Numeros,limite);
	       '2':Cargar_Vector2(Vector_Numeros,limite);
           '3':Listar_Vector(Vector_Numeros,limite);
        end;
        until opcion='0';
        clrscr;
        gotoxy(40,20);
        writeln('Gracias por utilizar nuestro sistema');

READKEY;
end.
