//Dada una matriz rectangular realizar un programa que devuelva el mayor de los elementos
//contenidos en ella, considerando solamente aquellos en los cuales la suma de sus subíndices es
//par. Es decir [1,1], [1,3], [1,5] [2,2], etc
program punto4_tp8;
uses crt;
const
     x=10;
     y=20;
type
    mt=array[1..x,1..y] of integer;
var
   matriz:mt;
   mayor:integer;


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
procedure mayor_par (mat:mt; var may:integer);
var f,c,pos_c,pos_f:integer;
begin
     may:=mat[1,1];
     pos_c:=1;
     pos_f:=0;
     for f:=1 to x do
     begin
          for c:=1 to y do
          begin
               if (f+c)mod 2=0 then
               begin
                    If (may<mat[f,c]) then
                    begin
                         may:=mat[f,c];
                         pos_f:=f;
                         pos_c:=c;
                    end;
               end;
          end;
     end;
     writeln ('En la posicion (', pos_f, ' , ', pos_c, ') esta el mayor valor de la matriz con el valor de ', may);
end;


begin
     inicializar (matriz);
     cargar (matriz);
     mostrar (matriz);
     mayor_par (matriz, mayor);
readkey;
end.
