program mientras;
uses crt;
const
     n=100;
type
    tvector = array [1..n] of integer;
var
   numeros:tvector;
   limite : integer;
   opcion: char;
   texto: string;



procedure inicializar(var num: tvector; var lim:integer);
var i: integer;
begin
     for i:=1 to n do
     begin
          num[i]:=0;
     end;
lim:=0;
end;
procedure cargar(var num:tvector; var lim:integer);
var aux:integer;
var opc: char;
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
          num[lim]:= aux;
          if lim<n then
          begin
               writeln ('quiere ingresar un valor');
               readln (opc);
          end
          else
              writeln ('El vector esta completo');
     end;
end;
procedure mostrar(num:tvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
         write (num[i]);
     end;
end;
procedure menu (tex:string);
begin

     writeln('--------Menu Principal---------');
     writeln('-------1-Inicializar--------');
     writeln('-------2-Cargar--------');
     writeln('-------3-Listar--------');
     writeln('-------4-menu--------');
     writeln('-------0-Salir--------');
     repeat
     write('ingrese la opcion que desea ejecutar: ');
       readln(opcion);
        case opcion of
	       '1':Inicializar (numeros, limite);
	       '2':Cargar (numeros, limite);
           '3':mostrar(numeros, limite);
           '4':menu(texto);
        end;
        until opcion='0';

end;


begin
CLRSCR;
       menu(texto);
READKEY;
end.
