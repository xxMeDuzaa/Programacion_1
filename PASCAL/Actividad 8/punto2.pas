//se tiene una empresa con 20 sucursales que verde distintos tipos de articulos (30).
//se desea acumular cantidad de ventas por sucursal y por articulo

program punto2_tp8;
uses crt;
const
     s=2;
     a=3;
type
    mt=array[1..s, 1..a] of integer;
var
   matriz:mt;

procedure inicializar (var mat:mt);
var
   fila, columna: integer;
begin
     for fila:=1 to s do
     for columna:=1 to a do
     begin
          mat[fila,columna]:=0;
     end;
end;
procedure cargar (var mat:mt);
var fila, columna:integer;
begin
     for fila:=1 to s do
     begin
          for columna:=1 to a do
          begin
               writeln ('Ingrese la cantidad de ariculos ', columna ,' vendidos en la sucursal ', fila);
               read (mat[fila,columna]);
          end;
     end;
end;
procedure mostrar (mat:mt);
var fila, columna: integer;
begin
     for fila:=1 to s do
     begin
          for columna:=1 to a do
          begin
               write (mat[fila, columna], ' ');
          end;
          writeln (' ');
     end;
end;
procedure ventas_sucursal (mat:mt);
var fila, columna:integer;
var c_suc: integer;
begin
     for fila:=1 to s do
     begin
          c_suc:=0;
          for columna:=1 to a do
          begin
               c_suc:=c_suc+ mat[fila, columna];
          end;
          writeln ('La cantidad de articulos vendidos en la sucursal ', fila, ' es de: ', c_suc);
     end;
end;
procedure ventas_articulos (mat:mt);
var fila, columna:integer;
var c_art: integer;
begin
     for columna:=1 to a do
     begin
          c_art:=0;
          for fila:=1 to s do
          begin
               c_art:=c_art+ mat[fila, columna];
          end;
          writeln ('La cantidad de articulos ', columna, ' vendidos en total es de: ', c_art);
     end;
end;


begin
     inicializar (matriz);
     cargar (matriz);
     mostrar (matriz);
     ventas_sucursal (matriz);
     ventas_articulos (matriz);
readkey;
end.
