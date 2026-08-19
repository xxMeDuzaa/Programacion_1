{
    Gabriel Omar Kazanski - gokazanski@gmail.com

    UADER - Universidad Autónoma de Entre Ríos
    FCyT - Facultad de Ciencia y Tecnología
    Sede Concepción del Uruguay

    Fundamentos de Programación
}

{ 
    Busqueda Binaria
}


program Busqueda_Binaria;
{$codepage UTF8}

uses crt;

const N=50;

Type
    T_vector = array [1..N] of integer;
    T_datos = integer;

var
    Vector: T_vector;
    Limite, Buscado, Posicion: T_datos;
    opcion: char;
    
procedure Inicializar (var Vec:T_vector; var Lim:T_datos);
var
    j:T_datos;
begin
    Lim:=0;
    for j:=1 to N do
        Vec[j]:=0;
end;	

Procedure Cargar_Vector(Var V: T_vector; Var Lim:T_datos);
Var 
    j, Numero: T_datos;
Begin
Randomize;
    For j := 1 to N do
    Begin
        Numero:= Random(900)+100;
        V[j]:=Numero;
        Inc(Lim);
    End;
End;

Procedure Listar_Vector(Vec: T_vector; Lim:T_datos);
Var 
    j: T_datos;
Begin
    For j := 1 to Lim do
    begin
        write(Vec[j]);  
        if j < Lim then
            write(' - ');
        if (j mod 10 =0) then
			writeln('');
    end; 
    writeln;
end;

Procedure Burbuja(Var Vec: T_vector; Lim:T_datos);
Var 
    i, j, Aux: T_datos;
Begin
    For i := 1 to Lim - 1 do
        For j := 1 to Lim - i do
            If Vec[j] > Vec[j + 1] then
            Begin
                Aux := Vec[j];
                Vec[j] := Vec[j + 1];
                Vec[j + 1] := Aux;
            End;
End;

procedure buscar_binario (vec: T_vector; Lim, bus: T_datos; var pos: T_datos);
var
primero, ultimo, medio:t_datos;
Begin
primero:=1;
ultimo:=Lim;
pos:=0;

while (pos=0) and (primero <= ultimo) do
begin
	medio:= (primero + ultimo) div 2;
	if (vec[medio]=bus)then
		pos:=medio
	else
		if vec[medio]>bus then
			ultimo:=(medio-1)
		else
		primero:= medio+1;
	end;
end;

BEGIN
	clrscr;
	Inicializar(Vector, Limite);
    Cargar_Vector(Vector, Limite);
    writeln('Vector Original');
    Listar_Vector(Vector, Limite);
    writeln('Vector Ordenado');
    Burbuja(Vector, Limite);
    Listar_Vector(Vector, Limite);
    Repeat
	writeln('Ingrese un numero a buscar');
	readln (Buscado);
	buscar_binario (Vector, Limite, Buscado, posicion);
	if Posicion <> 0 then
		writeln ('El numero buscado: ', Buscado,' Se encuentra en el vector en la posicion ', Posicion)
	else
		writeln ('El numero buscado: ', Buscado,' no se encuentra en la lista');
	
	writeln('s - para salir');
	readln (opcion);
	until opcion='s';
END.

