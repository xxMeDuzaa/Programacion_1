//Leer un vector de N elementos y emitir la posicion que ocupa el mayor de ellos.
program MayorEnVector;
uses crt;
const
     n=3;
type
    tvector= array [1.. n] of integer;
var
   numeros:tvector;
   posicion, maximo: integer;




procedure inicializar(var num: tvector);
var i:integer;
begin
     for i:= 1 to n do
     begin
          num[1]:= 0;
     end;
end;
procedure cargar(var num:tvector);
var i: integer;
begin
     for i:= 1 to n do
     begin
          writeln ('Ingrese el valor ubicado en ', i);
          readln (num[i]);
     end;
end;
procedure mostrar(num:tvector);
var i: integer;
begin
     for i:= 1 to n do
     begin
          writeln ('el valor ingresado es ', num[i]);
     end;
end;
procedure MaxComponente (num:tvector; var max:integer; var pos: integer);
var i:integer;
begin
     max := num[1];
     for i:= 1 to n do
     begin
          if (num[i]>=max) then
          begin
          max:= num[i];
          pos:=i;
          end;
     end;
end;


begin
     inicializar (numeros);
     cargar (numeros);
     mostrar (numeros);
     MaxComponente (numeros, maximo, posicion);
readkey;
end.
