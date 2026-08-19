//Supongamos que definimos un arreglo de 1000 pólizas de seguro de vida, cada una posee Nº de
//póliza, nombre del asegurado, dirección, año de nacimiento, cantidad asegurada y cuota. Codificar
//un algoritmo que permita ingresar pólizas en la estructura anterior. Además, se pide:
//- Mostrar los nombre y direcciones de las personas que cumplen 70 años en el corriente año.
//- Mostrar las personas cuya cuota es menor a $ 30.00.
//- Mostrar las personas que tengan asegurada un monto mayor a $100.000 ordenados alfabéticamente
//- Mostrar si Pedro Fernández está asegurado en la compañía.
program punto2_tp11;
uses crt;
const n=1000;
type
    seguro=record
    poliza:integer;
    nombre:string[30];
    direccion:string;
    nacimiento:integer;
    cantidad:real;
    cuota:real;
    end;

    tvector=array[1..n] of seguro;

var
   registro:seguro;
   vector:tvector;
   limite:integer;
   buscado:string;

procedure inicializar_r (var reg:seguro);
begin
     with reg do
     begin
          poliza:=0;
          nombre:=' ';
          direccion:=' ';
          nacimiento:=0;
          cantidad:=0.00;
          cuota:=0.00;
     end;
end;
procedure inicializar_v (var vec:tvector; var lim:integer; var bus:string);
var i:integer;
begin
     lim:=0;
     bus:=' ';
     for i:=1 to lim do
     begin
          inicializar_r(vec[i]);
     end;
end;
procedure cargar_r (var reg:seguro);
begin
     with reg do
     begin
          writeln('Ingrese el numero de poliza');
          readln (poliza);
          writeln('Ingrese el nombre');
          readln (nombre);
          writeln('Ingrese la direccion del cliente');
          readln (direccion);
          writeln('Ingrese el año de nacimiento');
          readln (nacimiento);
          writeln('Ingrese la cantidad asegurada');
          readln (cantidad);
          writeln('Ingrese el monto de la cuota');
          readln (cuota);
     end;
end;
procedure cargar_v (var vec:tvector; var lim:integer; var bus:string);
var aux:char;
begin
     writeln ('Ingrese el nombre de la persona a buscar');
     readln (bus);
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
procedure mostrar_r (reg:seguro);
begin
     with reg do
     begin
          writeln ('Numero de poliza: ', poliza);
          writeln ('Nombbre: ', nombre);
          writeln ('direccion: ', direccion);
          writeln ('Año de nacimiento: ', nacimiento);
          writeln ('cantidad asegurada: ', cantidad);
          writeln ('precio de la cuota: ', cuota);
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
//- Mostrar los nombre y direcciones de las personas que cumplen 70 años en el corriente año.
procedure setenta (vec:tvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
          if (vec[i].nacimiento=1954) then
          begin
               writeln ('Los datos de las personas que cumplen 70 años son los sig: ');
               writeln (vec[i].nombre);
               writeln (vec[i].direccion);
          end;
     end;
end;
//- Mostrar las personas cuya cuota es menor a $ 30.00.
procedure cuotas_menores (vec:tvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
          if (vec[i].cuota<30.00) then
          begin
               writeln ('Los datos de las personas con cuota menor a $30.00 son los sig: ');
               writeln (vec[i].nombre);
          end;
     end;
end;
//- Mostrar las personas que tengan asegurada un monto mayor a $100.000 ordenados alfabéticamente
procedure burbuja_nombre (var vec:tvector; lim:integer);
var i, j:integer;
var aux:seguro;
begin
     for i:=1 to lim-1 do
     begin
          for j:=1 to lim-i do
          begin
               if vec[j].nombre > vec[j+1].nombre then
               begin
                    aux:=vec[j];
                    vec[j]:=vec[j+1];
                    vec[j+1]:=aux;
               end;
          end;
     end;
end;
procedure cuotas_mayores (vec:tvector; lim:integer);
var i:integer;
begin
     writeln ('Los clientes con monto asegurado mayor a 100.000 son: ');
     for i:=1 to lim do
     begin
          if (vec[i].cantidad>100000) then
               writeln (vec[i].nombre)
          else
              writeln ('No hay monto mayor a 100.000');
     end;
end;
//- Mostrar si Pedro Fernández está asegurado en la compañía.
procedure persona_buscada (vec:tvector; lim:integer; bus:string);
var i:integer;
begin
     for i:=1 to lim do
     begin
          if (vec[i].nombre=bus) then
          writeln (vec[i].nombre, ' esta asegurado por la compania');
     end;
end;



begin
     inicializar_v (vector, limite, buscado);
     cargar_v (vector, limite, buscado);
     Writeln ('----Listado de los polizas: ------');
     mostrar_v (vector, limite);
     writeln ('--------------------------------------------------------------');
     setenta (vector, limite);
     writeln ('--------------------------------------------------------------');
     cuotas_menores (vector, limite);
     writeln ('--------------------------------------------------------------');
     burbuja_nombre (vector, limite);
     cuotas_mayores (vector, limite);
     writeln ('--------------------------------------------------------------');
     persona_buscada (vector, limite, buscado);
     writeln ('--------------------------------------------------------------');
     writeln ('Integrantes: Colazo, Ana Lucia y Mas Duarte, Maria Melina');
readkey;
end.
