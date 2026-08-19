//3. Se desea registrar las edades de los socios de un club en un vector. Se solicita:
//a- Cargar el vector hasta que la edad sea igual a 0
//b- Mostrar listado ordenado de forma ascendente de las edades.
//c- Calcule el promedio de edades.
//d- Muestre el socio de mayor edad.
program club;
uses crt;
const
     n=50;
type
    tvector = array [1..n] of integer;
    subrango=0..n;
var
   edad:tvector;
   limite:subrango;
   texto:string;


procedure inicializar (var ed:tvector; var lim:subrango);
var i:subrango;
begin
     lim:=0;
     for i:=1 to n do
     begin
          ed[i]:=0;
     end;
end;
procedure cargar(var ed:tvector; var lim:subrango);
var aux:integer;
begin
     writeln('ingrese un elemento: ');
     readln (aux);
     while (aux<>0) and (lim<n) do
     begin
          inc(lim);
          ed[lim]:=aux;
          writeln ('ingrese el elmento: ');
          readln(aux);
     end;
end;
procedure mostrar (ed:tvector; lim:subrango);
var i:subrango;
begin
     for i:= 1 to lim do
     writeln ('El elmento ', i, ' es ', ed[i]);
end;






begin

end.
