//- Se tiene una clase de 30 estudiantes, para c/u se almacenan los siguientes datos:
//- Nro_estudiante
//- Nombre
//Nota Se pide:
//a- Lista de alumnos con sus respectivas notas ordenados alfabéticamente.
//b- Nro. de estudiante con mayor nota.
//c- Nombre de estudiante de menor nota.
//d- Nota que obtuvo la alumna Laura Suárez.


program ej3;
uses crt;

const
     N=30;

type
    registro=record
    numero: integer;
    nombre: string;
    nota: integer;
    end;

    t_vector= array[1..N] of registro;

var
   vector: t_vector;
   regg: registro;
   limite: integer;

procedure inicializar_reg(var reg: registro);
begin
     with reg do
                begin
                     numero:=0;
                     nombre:=' ';
                     nota:=0;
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
                     writeln('Ingrese numero: ');
                     readln(numero);

                     if numero=0 then
                     exit;

                     writeln('Ingrese nombre: ');
                     readln(nombre);
                     writeln('Ingrese nota: ');
                     readln(nota);
                end;
end;

procedure cargar_vec(var v: t_vector; var lim: integer);
var i: integer;
begin
     writeln('Si desea salir, ingrese 0 como numero de estudiante');
     while lim<N do
     begin
          for i:=1 to N do
          begin
               lim:=lim +1;
               cargar_reg(v[i]);

               if v[i].numero=0 then
               exit;
          end;
     end;
end;

procedure mostrar_reg(reg: registro);
begin
     with reg do
     begin
          if numero<>0 then
          writeln(numero, ' - ', nombre, ' - nota: ', nota);
     end;
end;

procedure mostrar_vec(v: t_vector; lim: integer);
var i: integer;
begin
     for i:= 1 to lim do
     begin
          if v[i].numero<>0 then
          begin
               writeln(' ');
               mostrar_reg(v[i]);
          end;
     end;
end;

procedure mayor_nota(v: t_vector; lim: integer);
var i, nota_max, num_max: integer;
begin
     nota_max:=-1;
     num_max:=0;
     for i:= 1 to lim do
     begin
          if (v[i].nota>nota_max) and (v[i].numero<>0) then
          begin
               nota_max:=v[i].nota;
               num_max:=v[i].numero;
          end;
     end;
     writeln('El estudiante num ',num_max,' obtuvo la nota mas alta (',nota_max,')');
end;

procedure menor_nota(v: t_vector; lim: integer);
var i, nota_min: integer;
var nombre_min: string;
begin
     nota_min:=maxint;   //le asignamos el maximo valor
     nombre_min:=' ';
     for i:=1 to lim do
     begin
          if (v[i].nota<nota_min) and (v[i].numero<>0) then
          begin
               nota_min:=v[i].nota;
               nombre_min:=v[i].nombre;
          end;
     end;
     writeln('El alumno ',nombre_min,' obtuvo la nota mas baja (',nota_min,')');
end;

procedure laura_suarez(v: t_vector; lim: integer);
var i: integer;
begin
     for i:=1 to lim do
     begin
          if v[i].nombre='laura suarez' then
          writeln('Laura suarez obtuvo un: ',v[i].nota);
     end;
end;

procedure burbuja(var v: t_vector; lim: integer);
var i, j: integer;
    aux: registro;
begin
     for i:= 1 to lim - 1 do
     for j:= 1 to lim - i do
     begin
          if v[j].nombre>v[j+1].nombre then
          begin
               aux:=v[j];
               v[j]:=v[j+1];
               v[j+1]:=aux;
          end;
     end;
end;

begin
     inicializar_vec(vector, limite);
     cargar_vec(vector, limite);

     writeln(' ');
     writeln('----Lista de estudiantes antes de ordenar: ------');
     mostrar_vec(vector, limite);

     burbuja(vector, limite);

     writeln(' ');
     writeln('------Lista de estudiantes ordenada alfabeticamente: ------');
     mostrar_vec(vector, limite);
     writeln ('--------------------------------------------------------------');
     writeln(' ');
     mayor_nota(vector, limite);
     writeln ('--------------------------------------------------------------');
     menor_nota(vector, limite);
     writeln ('--------------------------------------------------------------');
     laura_suarez(vector, limite);
     writeln ('--------------------------------------------------------------');
     writeln(' ');
     writeln('Integrantes: Colazo, Ana Lucia y Mas Duarte, Melina');
     readkey;
end.

