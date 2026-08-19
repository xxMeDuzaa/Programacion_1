//Se leen los nombres, edades y alquileres que pagan los inquilinos de un edificio. Se pide calcular:
//a- Total recaudado por el consorcio en concepto de alquileres.
//b- Nombre del inquilino que paga el alquiler más caro.
//c- Nombre y edad del inquilino más viejo.
//d- Nombre y edad del inquilino más joven.
program punto6_tp11;
uses crt;
const
     n=200;
type
    inquilino=record
    nombre:string[30];
    edad:integer;
    alquiler:real;
    end;

    tvector=array[1..n]of inquilino;
var
   registro:inquilino;
   vector:tvector;
   limite, minima_e, maxima_e:integer;
   c_alquiler:real;

procedure inicializar_r (var reg:inquilino);
begin
     with reg do
     begin
          nombre:=' ';
          edad:=0;
          alquiler:=0.00;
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
procedure cargar_r (var reg:inquilino);
begin
     with reg do
     begin
          writeln('Ingrese el nombre y apellido');
          readln (nombre);
          writeln('Ingrese la edad');
          readln (edad);
          writeln('Ingrese el monto del alquiler');
          readln (alquiler);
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
procedure mostrar_r (reg:inquilino);
begin
     with reg do
     begin
          writeln ('Nombre y Apellido: ', nombre);
          writeln ('Edad: ', edad);
          writeln ('Monto del alquiler: $', alquiler:2:2);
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
//a- Total recaudado por el consorcio en concepto de alquileres.
procedure total_recaudado(vec:tvector; lim:integer; var c_alqui:real);
var i:integer;
begin
     c_alqui:=0;
     for i:=1 to lim do
     begin
          c_alqui:=c_alqui+vec[i].alquiler;
     end;
end;
//b- Nombre del inquilino que paga el alquiler más caro.
procedure burbuja_nombre (var vec:tvector; lim:integer);
var i, j:integer;
var aux:inquilino;
begin
     for i:=1 to lim-1 do
     begin
          for j:=1 to lim-i do
          begin
               if (vec[j].alquiler > vec[j+1].alquiler) then
               begin
                    aux:=vec[j];
                    vec[j]:=vec[j+1];
                    vec[j+1]:=aux;
               end;
          end;
     end;
     writeln('El inquilino que paga el alquiler mas caro es: ',vec[lim].nombre);
end;
//c- Nombre y edad del inquilino más viejo.
//d- Nombre y edad del inquilino más joven.
procedure burbuja_edad (var vec:tvector; lim:integer; var min_edad:integer; var max_edad:integer);
var i, j:integer;
var aux:inquilino;
begin
     min_edad:=0;
     max_edad :=0;
     for i:=1 to lim-1 do
     begin
          for j:=1 to lim-i do
          begin
               if (vec[j].edad > vec[j+1].edad) then
               begin
                    aux:=vec[j];
                    vec[j]:=vec[j+1];
                    vec[j+1]:=aux;
               end;
          end;
     end;
     min_edad:= vec[1].edad;
     max_edad := vec[lim].edad;
end;
procedure inquilino_menor (vec:tvector; lim:integer; min_edad:integer);
var i:integer;
begin
     for i:= 1 to lim do
     begin
          if (vec[i].edad)=(min_edad) then
          begin
               Writeln('Nombre: ', vec[i].nombre, ' Edad: ', vec[i].edad);
          end
          else
              i:=lim;
     end;
end;
procedure inquilino_mayor (vec:tvector; lim:integer; max_edad:integer);
var i:integer;
begin
     for i := lim downto 1 do
     begin
          if (vec[i].edad = max_edad) then
          begin
               Writeln('Nombre: ', vec[i].nombre, ' Edad: ', vec[i].edad);
          end
          else
              i:=1;

     end;
end;


begin
     inicializar_v (vector, limite);
     cargar_v (vector, limite);
     Writeln ('----Listado de los inquilinos: ------');
     mostrar_v (vector, limite);
     writeln ('--------------------------------------------------------------');
     total_recaudado(vector, limite, c_alquiler);
     writeln ('El total recaudado en alquiler es de: $', c_alquiler:2:2);
     writeln ('--------------------------------------------------------------');
     burbuja_nombre(vector, limite);
     writeln ('--------------------------------------------------------------');
     burbuja_edad(vector, limite, minima_e, maxima_e);
     writeln('El inquilino con mayor edad es: ');
     inquilino_mayor (vector, limite, maxima_e);
     writeln ('--------------------------------------------------------------');
     writeln('El inquilino con menor edad es: ');
     inquilino_menor (vector, limite, minima_e);
     writeln ('--------------------------------------------------------------');
     writeln ('Integrantes: Colazo, Ana Lucia y Mas Duarte, Maria Melina');
readkey;
end.
