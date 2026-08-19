//Leer un vector de 100 Numeros reales, un componente por vez. Emitir la sumatoria de sus componentes.
program punto1;
uses crt;
const
     n=100;
type
    tvector= array [1..n] of integer;
var
   numeros:tvector;
   resultado:integer;
   texto:string;

procedure inicializar(var num:tvector);
var i:integer;
begin
     for i:= 1 to n do
     begin
          num[i]:=0;
   end;
end;
procedure cargar (var num:tvector);
var i:integer;
begin
     for i:=1 to n do
     begin
          writeln ('ingrese un valor para la casilla ', i);
          readln (num[i]);
     end;
end;
procedure mostrar (num:tvector);
var i:integer;
begin
     for i:=1 to n do
     begin
          writeln (num[i]);
     end;
end;
procedure sumatoria (num:tvector; var res:integer);
var i:integer;
begin
     for i:=1 to n do
     res:=res+num[i];
end;
procedure menu (tex:string);
var opc:char;
begin
     writeln('--------Menu Principal---------');
     writeln('-------1-Inicializar-----------');
     writeln('-------2-Cargar----------------');
     writeln('-------3-Listar----------------');
     writeln('-------4-sumatoria-------------');
     writeln('-------5-menu------------------');
     writeln('-------0-Salir-----------------');
     repeat
     writeln ('ingrese la opcion que desea ejecutar:');
     readln (opc);
     case opc of
          '1':inicializar (numeros);
          '2':cargar (numeros);
          '3':mostrar (numeros);
          '4':
              begin
                   sumatoria (numeros, resultado);
                   writeln ('La suma de los elementos es de ', resultado);
              end;
          '5':menu (texto);
     end;
     until opc='0';
end;



begin
     menu (texto);
end.
