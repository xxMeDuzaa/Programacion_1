//Calcular la suma y el producto de los números pares comprendidos entre 20 y 500.

PROGRAM NUM_PAR;
USES CRT;

var num, suma, prod: integer;

begin
     prod := 1;
     suma:=0;
     writeln ('Ingrese un numero');
     readln (num);

     while (num>20) and (num<500) do
     begin
          if (num mod 2=0) then
          begin
               suma:=(suma + num);
               prod:=(prod * num);
          end;

          writeln ('Ingrese un numero');
          readln (num);
     end;


end.
