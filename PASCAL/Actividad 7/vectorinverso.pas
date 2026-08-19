//mostrar orden inverso del vector
program inverso;
uses crt;
const
     n=5;
type
    tvector = array [1..n] of integer;
    auxvector = array [1..n] of integer;
var
   numeros: tvector;
   auxnumeros: auxvector;
   limite:integer;
   texto:string;
   opcion:char;

procedure inicializar (var num:tvector; var lim:integer);
var i:integer;
begin
     for i:=1 to n do
     begin
          num[i]:=0;
     end;
lim:=0;
end;
procedure cargar (var num:tvector; var lim:integer);
var opc:char;
var aux:integer;
begin
     if lim<n then
     begin
          writeln ('quiere ingresar un numero (s/n)');
          readln (opc);
     end
     else
         writeln ('El vector esta completo');
     while (opc='s') and (lim<=n) do
     begin
          writeln ('ingrese un valor al vector');
          readln (aux);
          lim:=lim +1;
          num[lim]:= aux;
          if lim<n then
          begin
               writeln ('quiere ingresar un numero (s/n)');
               readln (opc);
          end
          else
               writeln ('El vector esta completo');
      end;
end;
procedure invertir (num:tvector; var auxn:auxvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
          auxn[i]:=num[lim];
          lim:=(lim-1);
     end;
end;
procedure mostrar(auxn:auxvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
         writeln (auxn[i]);
     end;
end;
procedure menu (tex:string);
begin
CLRSCR;
     writeln('--------Menu Principal---------');
     writeln('-------1-Inicializar-----------');
     writeln('-------2-Cargar----------------');
     writeln('-------3-invertir--------------');
     writeln('-------4-Mostrar---------------');
     writeln('-------5-menu------------------');
     writeln('-------0-Salir-----------------');
     repeat
     write('ingrese la opcion que desea ejecutar: ');
       readln(opcion);
        case opcion of
	       '1':Inicializar (numeros, limite);
	       '2':Cargar (numeros, limite);
           '3':invertir(numeros, auxnumeros, limite);
           '4':mostrar(auxnumeros, limite);
           '5':menu(texto);
        end;
        until opcion='0';
end;


begin
     menu(texto);
readkey;
end.
