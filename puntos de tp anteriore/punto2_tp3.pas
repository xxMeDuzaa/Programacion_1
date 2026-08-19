//Dadas las longitudes de los dos catetos de un triángulo rectángulo, hallar la longitud de la hipotenusa.
program punto2_tp3;
uses crt;

var cat1, cat2, hip : real;
begin
     writeln ('ingrese el valor del primer cateto');
     readln (cat1);
     writeln ('ingrese el valor del segundo cateto');
     readln (cat2);
     hip:= sqrt(sqr(cat1) + sqr(cat2));
     writeln ('El valor de la hipotenusa es de: ', hip:2:2);
     readkey;
End.

