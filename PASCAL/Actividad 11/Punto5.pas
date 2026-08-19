//En una librería se almacenan los datos de x cantidad de libros, por cada libro se tiene la siguiente información: código y stock.
//Realizar un programa que informe cuando se deba reponer stock de cada libro, considerando stock mínimo = 3 libros.
program punto5_tp11;
uses crt;
const n=1000;
type
    libro=record
    stock:integer;
    codigo:string[30];
    end;

    tvector=array[1..n] of libro;

var
   registro:libro;
   vector:tvector;
   limite:integer;

procedure inicializar_r (var reg:libro);
begin
     with reg do
     begin
          stock:=0;
          codigo:=' ';
     end;
end;
procedure inicializar_v (var vec:tvector; var lim:integer);
var i:integer;
begin
     lim:=0;
     for i:=1 to lim do
     begin
          inicializar_r(vec[i]);
     end;
end;
procedure cargar_r (var reg:libro);
begin
     with reg do
     begin
          writeln('Ingrese el codigo del libro');
          readln (codigo);
          writeln('Ingrese la cantidad en stock');
          readln (stock);
     end;
end;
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
procedure mostrar_r (reg:libro);
begin
     with reg do
     begin
          writeln ('Codigo del libro: ' ,codigo);
          writeln ('Cantidad en stock: ' ,stock);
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
procedure control_stock (vec:tvector; lim:integer);
var
   reponer:boolean;
   i:integer;
begin
     writeln ('Los libros a reponer son:');
     reponer:=false;
     for i:=1 to lim do
     begin
          if vec[i].stock<4 then
          begin
             writeln ('Codigo del libro: ',vec[i].codigo);
             writeln ('Cantidad en stock: ',vec[i].stock);
             writeln ('---');
             reponer:=true;
          end;
     end;
     if not reponer then
          writeln('No hay libros a reponer stock');
end;




begin
     inicializar_v (vector, limite);
     cargar_v (vector, limite);
     writeln ('-----Listado de libros-----');
     mostrar_v (vector, limite);
     writeln ('------------------------------------------------------------');
     control_stock (vector, limite);
     writeln ('------------------------------------------------------------');
     writeln ('Integrantes: Colazo, Ana Lucia y Mas Duarte, Maria Melina');
readkey;     
end.
