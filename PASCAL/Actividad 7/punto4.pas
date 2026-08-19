//Generar y emitir el vector A = (1,0,1,0,1,0, ...) de N elementos.
program VectorAlternante;
uses crt;
const
  N = 100;
type
  TVector = array[1..N] of integer;
var
  A: TVector;


procedure GenerarVectorAlternante(var B: TVector);
var
  i: integer;
begin
 for i := 1 to N do
  begin
    if i mod 2 = 0 then
      B[i] := 0
    else
      B[i] := 1;
  end;
end;
procedure EmitirVector(B: TVector);
var
  i: integer;
begin
  writeln('El vector A es:');
  for i := 1 to N do
  begin
    write(A[i], ' ');
  end;
  writeln;
end;



begin
  GenerarVectorAlternante(A);
  EmitirVector(A);

readkey;
end.
