//Calcular la media de una lista de 25 estudiantes de una clase de informática con notas en cuatro materias.
program punto1_tp8;
uses crt;
const
     e=2;
     m=4;
type
    mt=array [1..e,1..m] of real;

var
   matriz:mt;
   promedio:real;

procedure inicializar (var mat:mt);
var
   fila, columna: integer;
begin
     for fila:=1 to e do
     for columna:=1 to m do
     begin
          mat[fila,columna]:=0;
     end;
end;
procedure cargar (var mat:mt);
var fila, columna:integer;
begin
     for fila:=1 to e do
     begin
          for columna:=1 to m do
          begin
               writeln ('Ingrese la nota ', columna ,' del alumno ', fila);
               read (mat[fila,columna]);
          end;
     end;
end;
procedure mostrar (mat:mt);
var fila, columna: integer;
begin
     for fila:=1 to e do
     begin
          for columna:=1 to m do
          begin
               write (mat[fila, columna], ' ');
          end;
          writeln (' ');
     end;
end;
procedure media (mat:mt; var prom:real);
var f,c:integer;
var suma:real;
begin
     for f:=1 to e do
     begin
          for c:=1 to m do
          begin
               suma:=suma+ mat[f,c];
          end;
     end;
     prom:=(suma/(e*m));
     writeln('El promedio de las notas es de ', prom:2:2);
end;



begin
     inicializar (matriz);
     cargar (matriz);
     mostrar (matriz);
     media (matriz, promedio);
readkey;
end.
