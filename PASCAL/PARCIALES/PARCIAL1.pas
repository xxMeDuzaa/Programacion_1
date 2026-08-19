// Se tienen los datos de los inscriptos para acceder a una plan de viviendas,
//de cadauno se almacena Apellido y nombre, sueldo, antiguedad en el empleo, estado civil y cantidad de hijos.
//Se pide
//f-Realice un subprograma que cargue los datos hasta que el usuario lo desee.
//g- Listado ordenado de los aspirantes que sean casados y con hijos, que además
//posean una antiguedad mayor a un año en su empleo y que posean un sueldo mayor al sueldo mínimo vital y móvil (dato conocido).
//h- Muestre que cantidad de inscriptos cumplen con la condición anterior.
//i-Genere un vector auxiliar con los inscriptos que no cumplen con el punto B para informarles que no están en condiciones de ser evaluados.
//j- Indique si dentro del listado se encuentra inscripto Juan Pérez, si es asi muestre todos los datos.
program parcial1;
uses crt;
{$CODEPAGE UTF8}
const
     n=5000;
type
    vivienda=record
    nombre:string[30];
    sueldo:real;
    antiguedad:integer;
    civil:string[30];
    c_hijos:integer;
    end;

    tvector=array[1..n]of vivienda;
    yvector=array[1..n] of vivienda;
var
   vector:tvector;
   vector2:yvector;
   registro:vivienda;
   limite, cant_casados:integer;


procedure inicializar_r (var reg:vivienda);
begin
     with reg do
     begin
          nombre:=' ';
          sueldo:=0.00;
          antiguedad:=0;
          civil:=' ';
          c_hijos:=0;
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
procedure cargar_r (var reg:vivienda);
begin
     with reg do
     begin
          writeln('Ingrese el Apellido y nombre: ');
          readln (nombre);
          writeln('Ingrese el sueldo que posee: ');
          readln (sueldo);
          writeln('Ingrese la antiguedad laboral: ');
          readln (antiguedad);
          writeln('Ingrese el estado cicvil: ');
          readln (civil);
          writeln('Ingrese la cantidad de hijos: ');
          readln (c_hijos);
     end;
end;
//f-Realice un subprograma que cargue los datos hasta que el usuario lo desee.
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
procedure mostrar_r (reg:vivienda);
begin
     with reg do
     begin
          writeln ('Nombre y Apellido: ', nombre);
          writeln ('Sueldo: $', sueldo:2:2);
          writeln ('Antiguedad laboral: ', antiguedad, ' años');
          writeln ('Estado civil: ', civil);
          writeln ('Cantidad de hijos: ', c_hijos);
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
//g- Listado ordenado de los aspirantes que sean casados y con hijos,
// que además posean una antiguedad mayor a un año en su empleo
//y que posean un sueldo mayor al sueldo mínimo vital y móvil (dato conocido).
procedure burbuja_nombre (var vec:tvector; lim:integer);
var i, j:integer;
var aux:vivienda;
begin
     for i:=1 to lim-1 do
     begin
          for j:=1 to lim-i do
          begin
               if (vec[j].nombre > vec[j+1].nombre) then
               begin
                    aux:=vec[j];
                    vec[j]:=vec[j+1];
                    vec[j+1]:=aux;
               end;
          end;
     end;
end;
//h- Muestre que cantidad de inscriptos cumplen con la condición anterior.
procedure mostrar_casado (vec:tvector; lim:integer; var c_casados:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
          if (vec[i].civil='casado') and (vec[i].c_hijos>=1) and (vec[i].antiguedad>1) and (vec[i].sueldo>400000) then
          begin
               c_casados:=c_casados+1;
               mostrar_r (vec[i]);
          end;
     end;
end;
//i-Genere un vector auxiliar con los inscriptos que no cumplen con el punto B para informarles que no están en condiciones de ser evaluados.
procedure no_condicion (vec:tvector; lim:integer; var vec2:yvector);
var i,j:integer;
begin
     j:=1;
     for i:=1 to lim do
     begin
          if (vec[i].civil<>'casado') or (vec[i].c_hijos=0) or (vec[i].antiguedad=0) or (vec[i].sueldo<=400000) then
          begin
               vec2[j]:=vec[i];
               j:=j+1;
          end;
     end;
end;
//j- Indique si dentro del listado se encuentra inscripto Juan Pérez, si es asi muestre todos los datos.




begin
     inicializar_v (vector, limite);
     inicializar_v (vector2, limite);
     cargar_v (vector, limite);
     Writeln ('----Listado de los inscriptos: ------');
     mostrar_v (vector, limite);
     Writeln ('----Listado ordenado por Apellido y nombre de personas casadas y con hijos: ------');
     burbuja_nombre (vector,limite);
     mostrar_casado (vector, limite, cant_casados);
     writeln ('--------------------------------------------------------------');
     writeln ('La cantidad de personas casadas, con hijos, con mas de un año de antiguedad y con un sueldo superior al minimo es de: ', cant_casados);
     writeln ('--------------------------------------------------------------');
     Writeln ('----Listado de los inscriptos que no cumplen la condicion anterior: ------');
     no_condicion (vector,limite, vector2);
     writeln ('--------------------------------------------------------------');

     writeln ('------------------------------------------------------------');
     writeln ('Integrantes: Colazo, Ana Lucia y Mas Duarte, Maria Melina');
readkey;
end.
