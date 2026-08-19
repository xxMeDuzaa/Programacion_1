//Sea un lote de Numeros enteros positivos que finaliza con un cero que no debe ser
//procesado. Generar un vector con dichos valores y calcular la productoria de sus componentes.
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
          writeln ('ingrese un numero al vector: ');
          readln (aux);
          if aux>0 then
          begin
               lim:=lim+1;
               num[lim]:= aux;
          end;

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
         writeln (num[i]);
     end;
end;
procedure menu (tex:string);
begin
CLRSCR;
     writeln('--------Menu Principal---------');
     writeln('-------1-Inicializar-----------');
     writeln('-------2-Cargar----------------');
     writeln('-------3-Mostrar---------------');
     writeln('-------4-menu------------------');
     writeln('-------0-Salir-----------------');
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
