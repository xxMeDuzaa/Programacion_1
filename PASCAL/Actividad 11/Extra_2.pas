//2- Se tienen los datos de los afiliados que realizan aportes a obras sociales, de cada uno se almacena
//Apellido y nombre, Obra social, Monto de cuota y cantidad de integrantes del grupo familiar. Se pide:
//a- Realice un subprograma que cargue los datos hasta que el usuario lo desee.
//b- Listado ordenado por Obra Social y apellido y nombre.
//d- Mostrar total aportado a esta obra social por todos sus afiliados (IOSPER).
//e- Calcular total de familias que poseen más de 6 integrantes en su grupo familiar, y de éstos mostrar solo los que aportan más de 10000 pesos.
//f- Mostrar si Pablo Benitez es afiliado, de ser asi mostrar la cantidad de integrantes del grupo familiar y la obra social
program extra_2;
uses crt;
const
     n=50000;
type
    afiliado=record
    nombre:string[30];
    obra:string[30];
    cuota:real;
    integrantes:integer;
    end;

    tvector=array[1..n]of afiliado;
var
   registro:afiliado;
   vector:tvector;
   limite, c_integrantes, posicion:integer;
   buscado:string;
   c_iosper:real;


procedure inicializar_r (var reg:afiliado);
begin
     with reg do
     begin
          nombre:=' ';
          obra:=' ';
          cuota:=0.00;
          integrantes:=0;
     end;
end;
procedure inicializar_v (var vec:tvector; var lim:integer);
var i: integer;
begin
     lim:=0;
     for i:=1 to n do
     begin
          inicializar_r(vec[i]);
     end;
end;
procedure cargar_r (var reg:afiliado);
begin
     with reg do
     begin
          writeln('Ingrese el nombre y apellido');
          readln (nombre);
          writeln('Ingrese la obra social que posee');
          readln (obra);
          writeln('Ingrese el monto de la cuota');
          readln (cuota);
          writeln('Ingrese la cantidad de integrantes del grupo familar');
          readln (integrantes);
     end;
end;
//a- Realice un subprograma que cargue los datos hasta que el usuario lo desee.
procedure cargar_v (var vec:tvector; var lim:integer);
var aux:char;
begin
     writeln ('Ingrese una tecla, si desea salir ingrese 0');
     readln (aux);
     while ((aux<>'0') and (lim<n)) do
     begin
          lim:=lim+1;
          cargar_r(vec[lim]);
          writeln ('ingrese una tecla, si desea salir ingrese 0');
          readln (aux);
     end;
end;
//b- Listado ordenado por Obra Social y apellido y nombre.
procedure burbuja (var vec:tvector; lim:integer);
var i, j:integer;
var aux:afiliado;
begin
     for i:=1 to lim-1 do
     begin
          for j:=1 to lim-i do
          begin
               if (vec[j].nombre + ' ' + vec[j].obra > vec[j+1].nombre + ' ' + vec[j+1].obra) then
               begin
                    aux:=vec[j];
                    vec[j]:=vec[j+1];
                    vec[j+1]:=aux;
               end;
          end;
     end;
end;
procedure mostrar_r (reg:afiliado);
begin
     with reg do
     begin
          writeln ('Nombre y Apellido: ', nombre);
          writeln ('Obra social: ', obra);
          writeln ('Monto de la cuota: $', cuota:2:2);
          writeln ('Cantidad de integrantes: ', integrantes);
     end;
end;
procedure mostrar_v (vec:tvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
          mostrar_r (vec[i]);
     end;
end;
//d- Mostrar total aportado a esta obra social por todos sus afiliados (IOSPER).
//procedure aporte_iosper (vec:tvector; lim:integer; var c_iosper:real);
//var i:integer;
//begin
//     for i:=1 to lim do
//     begin
//          if (vec[i].obra='iosper') then
 //         c_iosper:=c_iosper+(vec[i].cuota);
//     end;
//end;
Procedure Burbuja_iosper(Var Vec:tvector; Lim:integer);
Var 
    i, j:integer;
    Aux: afiliado;

Begin
    For i := 1 to Lim - 1 do
        For j := 1 to Lim - i do
            If Vec[j].obra > Vec[j + 1].obra then
            Begin
                Aux := Vec[j];
                Vec[j] := Vec[j + 1];
                Vec[j + 1] := Aux;
            End;
End;
procedure buscar_binario (vec: tvector; Lim:integer; bus:string; var pos: integer);
var
primero, ultimo, medio:integer;
Begin
primero:=1;
ultimo:=Lim;
pos:=0;

while (pos=0) and (primero <= ultimo) do
begin
	medio:= (primero + ultimo) div 2;
	if (vec[medio].obra=bus)then
		pos:=medio
	else
		if vec[medio].obra>bus then
			ultimo:=(medio-1)
		else
		primero:= medio+1;
	end;
end;
//e- Calcular total de familias que poseen más de 6 integrantes en su grupo familiar, y de éstos mostrar solo los que aportan más de 10000 pesos.
procedure mas_integrantes (vec:tvector; lim:integer; var c_inte:integer);
var i:integer;
var familia:boolean;
begin
     familia:=false;
     c_inte:=0;
     writeln ('Las familias con mas de 6 integrantes y que aportan mas de $10.000 son:');
     for i:=1 to lim do
     begin
          if vec[i].integrantes>6 then
          begin
               c_inte:=c_inte+1;
               if vec[i].cuota>10000 then
               begin
                  writeln (vec[i].nombre);
                  familia:=true;
               end;
          end;
     end;
     if familia=false then
        writeln ('No hay familia de mas de 6 integrantes que superen los $10.000');
end;
//f- Mostrar si Pablo Benitez es afiliado, de ser asi mostrar la cantidad de integrantes del grupo familiar y la obra social
procedure persona_buscada (vec:tvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
          if (vec[i].nombre='pablo benitez') then
          begin
               writeln (vec[i].nombre, ' esta afiliado.');
               writeln ('Cantidad de integrantes:', vec[i].integrantes);
               writeln ('Obra social: ', vec[i].obra);
          end;
     end;
end;





begin
     inicializar_v (vector, limite);
     cargar_v (vector, limite);
     burbuja (vector, limite);
     Writeln ('----Listado ordenado por Nombre y Obra social: ------');
     mostrar_v (vector, limite);
     writeln ('--------------------------------------------------------------');
     burbuja_iosper (vector, limite);
     buscado:='iosper';
     buscar_binario (vector, limite,buscado, posicion);
     if posicion<>0 then
     begin
          while (buscado=vector[posicion-1].obra) and (posicion>1) do
                posicion:=posicion-1;
          while (buscado=vector[posicion].obra) and (posicion<=limite) do
          begin
               c_iosper:=c_iosper+vector[posicion].cuota;
               posicion:=posicion+1;
          end;
          Writeln ('El total aportado en IOSPER por todos sus afiliados es de: $', c_iosper:2:2);
     end
     else
         writeln ('No hay afiliados de iosper');
     writeln ('--------------------------------------------------------------');
     mas_integrantes (vector, limite, c_integrantes);
     writeln ('Cantidad de afiliados con mas de 6 integrantes: ', c_integrantes:2);
     writeln ('--------------------------------------------------------------');
     persona_buscada (vector, limite);
     writeln ('------------------------------------------------------------');
     writeln ('Integrantes: Colazo, Ana Lucia y Mas Duarte, Maria Melina');
readkey;
end.
