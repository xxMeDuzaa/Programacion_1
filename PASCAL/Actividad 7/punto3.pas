//Leer un vector de N elementos, de a uno por vez. Generar y emitir
//la sumatoria de sus componentes de posición par.

program sumatoria_par;
uses crt;

const
     n=10;
Type
    t_vector = array [1..n] of integer;
var
   numeros: T_vector;
   sum, sumatoria: integer;


procedure inicializar(var num: t_vector);
var i:integer;
begin
     for i:= 1 to n do
     begin
          num[i]:= 0;
     end;
end;
procedure cargar(var num:t_vector);
var i: integer;
begin
     for i:= 1 to n do
     begin
          writeln ('Ingrese el valor ubicado en ', i);
          readln (num[i]);
     end;
end;
procedure mostrar(num:t_vector);
var i: integer;
begin
     for i:= 1 to n do
     begin
          writeln ('el valor ingresado es ', num[i]);
     end;
end;
procedure suma_pares(num:t_vector; var suma:integer);
var i:integer;
begin
     for i:=1 to n do
     begin
          if (i mod 2=0) then
          begin
               suma:= suma + num[i];
          end;
     end;
end;



begin
     inicializar (numeros);
     cargar (numeros);
     mostrar(numeros);
     suma_pares (numeros, sum);
     writeln ('la sumatoria de los numeros pares es: ', sum);

readkey;
end.
