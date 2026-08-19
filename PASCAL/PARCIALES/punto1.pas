//Hacer un algoritmo que:
//- Lea una lista de numeros de teclado que culmina con uno negativo.
//- Los ordene en forma creciente y Visualice la lista ordenada.
//- Buscar si existe el N 27 en la lista

program punto1;
uses crt;
const
     n=100;
type
    tvector=array [1..n] of integer;
    subrango=0..n;

var
   textoo:string;
   vector:tvector;
   limite,posicion:subrango;
   buscado:integer;
   opcion:char;


Procedure Inicializar(Var v:tvector; var lim:subrango);
Var
   j:subrango;
Begin
     lim:=0;
     For j:= 1 to N do
         v[j]:=0;
End;
procedure cargar(var v:tvector; var lim:subrango);
var
   aux:integer;
   opc: char;
begin
     if lim<n then
     begin
          writeln ('quiere ingresar un valor (s/n)');
          readln (opc);
     end
     else
         writeln ('El vector esta completo');
     while (opc='s') and (lim<=n) do
     begin
          lim:=lim+1;
          writeln ('ingrese un numero al vector: ');
          readln (aux);
          if aux>=0 then
             v[lim]:= aux;
          if lim<n then
          begin
               writeln ('quiere ingresar un valor');
               readln (opc);
          end
          else
              writeln ('El vector esta completo');
     end;
end;
Procedure Burbuja(Var v:tvector; Lim:subrango);
Var 
    i, j:subrango;
    aux:integer;
Begin
    For i := 1 to Lim - 1 do
        For j := 1 to Lim - i do
            If V[j] > V[j + 1] then
            Begin
                Aux := V[j];
                V[j] := V[j + 1];
                V[j + 1] := Aux;
            End;
End;
procedure buscar_binario (v:tvector; Lim:subrango; bus:integer; var pos:subrango);
var
   primero, ultimo, medio:subrango;
Begin
     primero:=1;
     ultimo:=Lim;
     pos:=0;
     while (pos=0) and (primero <= ultimo) do
     begin
          medio:= (primero + ultimo) div 2;
          if (v[medio]=bus)then
             pos:=medio
          else
              if v[medio]>bus then
                 ultimo:=(medio-1)
              else
		            primero:= medio+1;
	end;
end;
procedure mostrar (v:tvector; lim:subrango);
var j:subrango;
begin
     for j:=1 to lim do
         writeln (v[j]);
end;
procedure menu(tex:string);
begin
CLRSCR;

        writeln('--------Menu Principal---------');
		writeln('-------1-Inicializar-----------');
		writeln('-------2-Cargar----------------');
		writeln('-------3-Ordenar---------------');
        writeln('-------4-buscado---------------');
        writeln('-------5-mostrar---------------');
        writeln('-------0-Salir-----------------');
        repeat
        write('ingrese la opcion que desea ejecutar: ');
		readln(opcion);
        case opcion of
	       '1':Inicializar(Vector,limite);
	       '2':Cargar(vector,limite);
           '3':burbuja (vector,limite);
           '4':buscar_binario (vector, limite, buscado, posicion);
           '5':mostrar(vector,limite);
        end;
        until opcion='0';
        clrscr;
end;

begin
     menu(textoo);
end.
