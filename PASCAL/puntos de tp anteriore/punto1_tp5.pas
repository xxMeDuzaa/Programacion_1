// Ingresar 5 pares de valores, en cada oportunidad emitir ambos valores y si ambos son positivos, emitir también su promedio.

program suma_valor;
uses crt;

var num1, num2 , i : integer;
var prom : real;
begin
     for i:= 1 to 5 do
     begin
          writeln ('Ingrese el primer valor');
          readln (num1);
          writeln ('Ingrese el segundo valor');
          readln (num2);

          if (num1>0) and (num2>0) then
          begin
               prom:= (num1 + num2)/2 ;
               writeln ('El promedio de los numeros es de: ', prom:2:2);
          END
          ELSE
              writeln ('No se puede hacer el promedio');
     end;
READKEY
end.

