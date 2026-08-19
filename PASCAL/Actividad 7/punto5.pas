// Leer un vector de 10 elementos reales y emitir las siguientes leyendas segUn,
//corresponda:El vector tiene todas sus componentes positivas, El vector tiene
//componentes negativas, El vector tiene algUn cero.
program VectorReales;
uses crt;
const
     n=5;
type
    tvector= array[1..n] of real;
var
   numeros: tvector;
   c1, c2,c3: integer;




procedure entrada (var num:tvector);
var i: integer;
begin
     for i:= 1 to n do
     begin
          num[1]:=0;
     end;
end;
procedure cargar (var num:tvector);
var i:integer;
begin
     for i:= 1 to n do
     begin
          writeln ('ingrese un numero');
          readln(num[i]);
     end;
end;
procedure conteo(num:tvector; var co1, co2, co3: integer);
var i:integer;
begin
     co1:=0;
     co2:=0;
     co3:=0;
     for i:= 1 to n do
     begin
          if num[i]>0 then
             co1:=co1+1
          else
              if num[i]<0 then
                 co2:=co2+1
              else
                  co3:=co3+1
     end;
end;




begin
     entrada(numeros);
     cargar (numeros);
     conteo (numeros, c1, c2, c3);
     if c1=n then
     begin
          writeln ('Los numeros son positivos')
     end
     else
         if (c2>0) and (c3>0) then
            writeln ('Tiene negativos y algun cero')
         else
             if c2>0 then
                writeln ('Tiene negativos')
             else
                 write ('tiene algun cero');
readkey;
end.
