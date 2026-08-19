//Leer tres numeros de a una por vez, calcular su suma y su producto

program punto1;
USES crt;
var num1, num2, num3, suma, prod : integer;
begin
     writeln (' ingrese el primer numero: ');
     readln (num1);
     writeln ('ingrese el segundo numero: ');
     readln (num2);
     writeln ('ingrese el tercer numero: ');
     readln (num3);
     suma:= num1 + num2 + num3;
     writeln ('La suma de los numeros es de: ', suma);
     prod:= num1 * num2 * num3;
     writeln ('El producto de los numeros es de: ', prod);
     READKEY;
End.
