//Un arreglo de registros contiene la descripción de personas a efectos estadísticos, Cada registro
//tiene los campos: nombre, edad, peso, sexo, altura, color de piel, color de ojos y nacionalidad. Se pide:
//- Cantidad de personas con más de sesenta años.
//- Cantidad de mujeres de más de 1,70m.
//Porcentaje de personas con menos de 50Kg. de peso.
//- % de hombres de origen cubano.
//- % de mujeres argentinas.
//- % de personas con menos de 30 años y ojos violetas
program punto1_tp11;
uses crt;
const n=100;
type
    persona=record
    nombre:string[30];
    edad:integer;
    peso:real;
    sexo:char;
    altura:real;
    piel:string[30];
    ojos:string[30];
    nacionalidad:string[30];
    end;

    tvector= array[1..n] of persona;
var
   registro:persona;
   vector:tvector;
   limite, c_personas:integer;


procedure inicializar_r (var reg:persona);
begin
     with reg do
     begin
          nombre:=' ';
          edad:=0;
          peso:=0.00;
          sexo:=' ';
          altura:=0.00;
          piel:=' ';
          ojos:=' ';
          nacionalidad:=' ';
     end;
end;
procedure inicializar_v (var vec:tvector; var lim:integer; var c_per:integer);
var i: integer;
begin
     lim:=0;
     c_per:=0;
     for i:=1 to n do
     begin
          inicializar_r(vec[i]);
     end;
end;
procedure cargar_r (var reg:persona);
begin
     with reg do
     begin
          writeln('Ingrese el nombre');
          readln (nombre);
          writeln('Ingrese la edad');
          readln (edad);
          writeln('Ingrese el peso');
          readln (peso);
          writeln('Ingrese el sexo (F/M)');
          readln (sexo);
          writeln('Ingrese la altura');
          readln (altura);
          writeln('Ingrese el color de piel');
          readln (piel);
          writeln('Ingrese el color de ojos');
          readln (ojos);
          writeln('Ingrese la nacionalidad');
          readln (nacionalidad);
     end;
end;
procedure cargar_v (var vec:tvector; var lim:integer; var c_per:integer);
var aux:char;
begin
     c_per:=0;
     writeln ('Ingrese una tecla, si desea salir ingrese 0');
     readln (aux);
     while ((aux<>'0') and (lim<n)) do
     begin
          lim:=lim+1;
          c_per:=c_per+1;
          cargar_r(vec[lim]);
          writeln ('ingrese una tecla, si desea salir ingrese 0');
          readln (aux);
     end;
end;
procedure mostrar_r (reg:persona);
begin
     with reg do
     begin
          writeln ('Nombre: ', nombre);
          writeln ('Edad: ', edad);
          writeln ('Peso: ', peso);
          writeln ('Sexo: ', sexo);
          writeln ('Altura: ', altura);
          writeln ('Color de piel: ', piel);
          writeln ('Color de ojos: ', ojos);
          writeln ('Nacionalidad: ', nacionalidad);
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
procedure sesenta_an(vec:tvector; lim:integer); //- Cantidad de personas con más de sesenta años.
var c_edad, i:integer;
begin
     c_edad:=0;
     for i:=1 to lim do
     begin
          if vec[i].edad > 60 then
          c_edad:=c_edad+1;
     end;
     writeln ('La cantidad de personas mayores a 60 años es de: ', c_edad);
end;
procedure mujeres_altas (vec:tvector; lim:integer); //- Cantidad de mujeres de más de 1,70m.
var c_altura, i:integer;
begin
     c_altura:=0;
     for i:=1 to lim do
     begin
          if ((vec[i].sexo ='f') and (vec[i].altura > 1.70)) then
          c_altura:=c_altura+1;
     end;
     writeln ('La cantidad de mujeres con altura mayor a 1.70 es de: ', c_altura);
end;
procedure peso_bajo (vec:tvector; lim:integer; c_per:integer);//Porcentaje de personas con menos de 50Kg. de peso.
var
   i, c_peso:integer;
   prom:real;
begin
     prom:=0;
     c_peso:=0;
     for i:=1 to lim do
     begin
          if (vec[i].peso < 50) then
          c_peso:=c_peso+1;
     end;
     prom:=(c_peso*100) div c_per;
     writeln ('El porcentaje de personas con peso menor a 50kg es de: ', prom:2:2);
end;
procedure hombres_cubanos (vec:tvector; lim:integer; c_per:integer);//- % de hombres de origen cubano.
var i, c_homb:integer;
var prom:real;
begin
     prom:=0;
     c_homb:=0;
     for i:=1 to lim do
     begin
          if ((vec[i].sexo='m') and (vec[i].nacionalidad='cubano')) then
          c_homb:=c_homb+1;
     end;
     prom:=(c_homb*100) div c_per;
     writeln ('El porcentaje de hombres cubanos es de: ', prom:2:2);
end;
procedure mujeres_argentinas (vec:tvector; lim:integer; c_per:integer);//- % de mujeres argentinas.
var i, c_muj:integer;
var prom:real;
begin
     prom:=0;
     c_muj:=0;
     for i:=1 to lim do
     begin
          if ((vec[i].sexo='f') and (vec[i].nacionalidad='argentina')) then
          c_muj:=c_muj+1;
     end;
     prom:=(c_muj*100) div c_per;
     writeln ('El porcentaje de mujeres argentinas es de: ', prom:2:2);
end;
procedure treinta_violeta (vec:tvector; lim:integer; c_per:integer);//- % de personas con menos de 30 años y ojos violetas
var i, c_ojos:integer;
var prom:real;
begin
     prom:=0;
     c_ojos:=0;
     for i:=1 to lim do
     begin
          if ((vec[i].ojos='violeta') and(vec[i].edad<30)) then
          c_ojos:=c_ojos+1;
     end;
     prom:=(c_ojos*100)/c_per;
     writeln ('El porcentaje de personas menores de 30 y con ojos violetas es de: ', prom:2:2);
end;





begin
     inicializar_v (vector, limite, c_personas);
     cargar_v (vector, limite, c_personas);
     mostrar_v (vector, limite);
     sesenta_an (vector, limite);
     mujeres_altas (vector, limite);
     peso_bajo (vector, limite, c_personas);
     hombres_cubanos (vector, limite, c_personas);
     mujeres_argentinas (vector, limite, c_personas);
     treinta_violeta (vector, limite , c_personas);
readkey;
end.
