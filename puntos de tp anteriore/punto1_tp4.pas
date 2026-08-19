//Determinar si un número leído es positivo
program punto1_tp4;
uses crt;
var num : integer;

begin
     writeln ('Ingrese un numero');
     readln (num);
     if num>0 then
     writeln ('El numero ingresado es positico')
     else
     BEGIN
          if num=0 then
          writeln ('El numero ingresado es nulo')
          else
          writeln ('El numero ingresado no es positivo');
     end;
     READKEY
End.
