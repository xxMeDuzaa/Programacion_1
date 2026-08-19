//Leer un arreglo de 20 elementos de tipo caracter. Generar y emitir otro vector B tal que B[i] = A[i]
program VectorByA;
uses crt;
const
     n=20;
type
    tvector = array [1 .. n] of char;
var
   A: tvector;
   B: tvector;




procedure inicializar(var Aa: tvector);
var i:integer;
begin
     for i:= 1 to n do
     begin
          Aa[1]:= ' ';
     end;
end;
procedure cargar(var Aa:tvector);
var i: integer;
begin
     for i:= 1 to n do
     begin
          writeln ('Ingrese el valor ubicado en ', i);
          readln (Aa[i]);
     end;
end;
procedure igualar (Aa:tvector; var Bb:tvector);
var i: integer;
begin
     for i := 1 to n do
     begin
          Bb[i]:= Aa[i]
     end;
end;
procedure mostrar(Aa:tvector);
var i: integer;
begin
     for i:= 1 to n do
     begin
          writeln ('el valor ingresado es ', Aa[i]);
     end;

end;




begin
     inicializar (A);
     inicializar(B);
     cargar (A);
     Igualar (A, B);
     writeln ('El vector original es: ');
     mostrar (A);
     writeln ('El vector nuevo es: ');
     mostrar (B);
readkey;
end.


