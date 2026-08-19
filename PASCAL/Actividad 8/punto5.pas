// Se tiene una matriz de 150 filas y 12 columnas de celdas reales. Las filas representan 150 clientes
//y las columnas los 12 meses del año. Cada celda contiene el monto total facturado a cada cliente
//c/mes. Se pide:
//a- Mostrar el monto facturado al cliente 142 en el mes de Agosto.
//b- Mostrar el Nº de cliente que registró el mayor monto de facturación mensual.
//C- Mostrar en que mes se registró la menor facturación mensual para un cliente.

program punto5_tp8;
uses crt;
const
     x=150;
     y=12;
type
    mt=array[1..x,1..y] of real;
var
   matriz:mt;
   cliente_a, cliente_b:integer;


procedure inicializar (var mat:mt);
var f, c: integer;
begin
     for f:=1 to x do
     for c:=1 to y do
     begin
          mat[f,c]:=0;
     end;
end;
procedure cargar (var mat:mt);
var f, c:integer;
begin
     for f:=1 to x do
     begin
          for c:=1 to y do
          begin
               writeln ('Ingrese el valor ubicado en columan ', c ,' y fila ', f);
               read (mat[f,c]);
          end;
     end;
end;
procedure mostrar (mat:mt);
var f, c: integer;
begin
     for f:=1 to x do
     begin
          for c:=1 to y do
          begin
               write (mat[f, c], ' ');
          end;
          writeln (' ');
     end;
end;
//a- Mostrar el monto facturado al cliente 142 en el mes de Agosto.
procedure cliente_fijo (mat:mt; var cli_a: integer);
var
   f,c:ineteger;
begin
     for f:=1 to x do
     for c:=1 to y do
     begin
          if c
     end;
end;
//b- Mostrar el Nº de cliente que registró el mayor monto de facturación mensual.
procedure mayor_facturacion (mat:mt; var cli_b:integer);
var
   max:real;
   f,c:integer;
begin
     cli_b:=1;
     max:=0;
     for f:=1 to x do
     for c:=1 to y do
     begin
          if max<mat[f,c] then
          begin
               max:=mat[f,c];
               cli_b:=f;
          end;
     end;
end;
//C- Mostrar en que mes se registró la menor facturación mensual para un cliente.


begin
     inicializar (matriz);
     cargar (matriz);
     mostrar (matriz);
     cleinet_fijo (matriz, cliente_a);
     writeln ('El monto facturado al cliente 142 en el mes de Agosto es de: ', cliente_a);
     mayor_facturacion (matriz, cliente_b);
     writeln ('El N| de cleinte con mayor facturacion es: ', cliente_b);
readkey;
end.
