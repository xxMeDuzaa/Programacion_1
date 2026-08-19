//1- Se tiene una lista de los inscriptos a un concurso de canto.
//De cada uno se tiene: apellido y nombre, edad, canción que interpretará y autor de la misma.
//Se pide:
//A – Definir la estructura necesaria para representar el problema y cargarla con los datos de cada concursante.
//B - Calcular promedio de edad de los concursantes.
//C - Crear una lista con los concursantes menores de 18 años.
//D - Listado ordenado por apellido y nombre de todos los concursantes.
//E – Determinar si existe al menos una canción cuya autora es Adele.
//F - Listado ordenado por autores de las canciones que se interpretarán.
//G - Determinar porcentaje de menores a 18 años sobre el total.

program extra_1;
uses crt;

const
     N=100;

type
    registro=record
    ap_nom: string;
    edad: integer;
    cancion: string;
    autor: string;
    end;

    t_vector=array[1..N] of registro;

var
   regg: registro;
   vector: t_vector;
   limite: integer;

procedure inicializar_reg(var reg: registro);
begin
     with reg do
     begin
          ap_nom:=' ';
          edad:= 0;
          cancion:=' ';
          autor:=' ';
     end;
end;

procedure inicializar_vec(var v: t_vector; var lim: integer);
var i: integer;
begin
     lim:=0;
     for i:= 1 to N do
     begin
          inicializar_reg(v[i]);
     end;
end;

procedure cargar_reg(var reg: registro);
begin
     with reg do
     begin
          writeln('Ingrese apellido y nombre: ');
          readln(ap_nom);

          if ap_nom<>'x' then        //para salir del bucle
          begin
               writeln('Ingrese edad: ');
               readln(edad);
               writeln('Ingrese cancion interpretada: ');
               readln(cancion);
               writeln('Ingrese autor: ');
               readln(autor);
          end;
     end;
end;

procedure cargar_vec(var v: t_vector; var lim: integer);
var i: integer;
begin
     writeln('Si desea salir, ingrese "x" en apellido y nombre');    //para salir del bucle
     for i:= 1 to N do
     begin
          writeln('--Concursante ',i,' --');
          cargar_reg(v[i]);

          if v[i].ap_nom='x' then
          exit;

          lim:=lim+1;
     end;
end;

procedure mostrar_reg(reg: registro);
begin
     with reg do
     begin
          if ap_nom<>'x' then       //para mostrar solo los datos validos
          begin
               writeln('Apellido y nombre: ',ap_nom);
               writeln('Edad: ',edad);
               writeln('Cancion: ',cancion);
               writeln('Autor: ',autor);
          end;
     end;
end;

procedure mostrar_vec(v: t_vector; lim: integer);
var i: integer;
begin
     for i:= 1 to lim do
     begin
          if v[i].ap_nom='x' then           //para mostrar solo los datos validos
          exit;
          writeln(' ');
          writeln('--Concursante ',i,' --');
          mostrar_reg(v[i]);
     end;
end;

procedure promedio_edad(v: t_vector; lim: integer);
var i: integer;
    ac_edad, promedio: real;
begin
     ac_edad:=0;
     promedio:=0;
     for i:=1 to lim do
     begin
          ac_edad:=ac_edad+v[i].edad;
     end;
     promedio:= ac_edad/lim;
     writeln('****************');
     writeln('La edad promedio de los concursantes es de: ',promedio:2:2,' anios');
end;

procedure menores_dieciocho(v: t_vector; lim: integer);
var i: integer;
begin
     writeln(' ');
     writeln('Lista de concursantes menores a 18 anios: ');
     for i:= 1 to lim do
     begin
          if v[i].edad<18 then
          writeln(v[i].ap_nom)
     end;
end;

procedure burbuja_apynom(var v:t_vector; lim: integer);
var i, j: integer;
    aux: registro;
begin
     for i:= 1 to lim - 1 do
     for j:=1 to lim - i do
     begin
          if v[j].ap_nom>v[j+1].ap_nom then
          begin
               aux:=v[j];
               v[j]:=v[j+1];
               v[j+1]:=aux;
          end;
     end;
end;

procedure autor_adele(v: t_vector; lim: integer);
var i: integer;
    adele: boolean;
begin
     adele:=false;
     for i:= 1 to lim do
     begin
          if v[i].autor='adele' then
          begin
               writeln('Adele es un autor');
               adele:=true;
          end;
     end;
     if adele=false then
     writeln('Adele no se encuentra dentro de los autores');
end;

procedure burbuja_autor(var v: t_vector; lim: integer);
var i, j: integer;
    aux: registro;
begin
     for i:=1 to lim - 1 do
     for j:=1 to lim - i do
     begin
          if v[j].autor>v[j+1].autor then
          begin
               aux:=v[j];
               v[j]:=v[j+1];
               v[j+1]:=aux;
          end;
     end;
end;

procedure porcentaje_menores(v: t_vector; lim: integer);
var i, cont_edad: integer;
    porcentaje: real;
begin
     cont_edad:=0;
     porcentaje:=0;
     for i:=1 to lim do
     begin
          if v[i].edad<18 then
          cont_edad:= cont_edad+1
     end;
     porcentaje:= (cont_edad*100)/lim;
     writeln('El porcentaje de concursantes menores a 18 anios es de: ',porcentaje:2:2,'%');
end;

begin
     inicializar_vec(vector, limite);
     cargar_vec(vector, limite);
     writeln('-----Lista de concursantes antes de ordenar: ------');
     mostrar_vec(vector, limite);
     burbuja_apynom(vector, limite);
     writeln('-----Listado ordenado por apellido y nombre: ------');
     mostrar_vec(vector, limite);
     writeln ('------------------------------------------------------------');
     promedio_edad(vector, limite);
     writeln ('------------------------------------------------------------');
     menores_dieciocho(vector, limite);
     writeln ('------------------------------------------------------------');
     autor_adele(vector, limite);
     burbuja_autor(vector, limite);
     writeln('-------Listado ordenado por autores: -------');
     mostrar_vec(vector, limite);
     writeln ('------------------------------------------------------------');
     porcentaje_menores(vector, limite);
     writeln ('--------------------------------------------------------------');
     writeln('Integrantes: Colazo, Ana Lucia y Mas Duarte, Melina');
     readkey;
end.
