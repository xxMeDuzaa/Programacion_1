
{
    Gabriel Omar Kazanski - gokazanski@gmail.com

    UADER - Universidad Autónoma de Entre Ríos
    FCyT - Facultad de Ciencia y Tecnología
    Sede Concepción del Uruguay

    Fundamentos de Programación
}

{ 
    Métodos de Ordenamiento con Menú
}

program Ordenamiento;
uses crt;

const N=10;

Type
    T_vector = array[1..N] of integer;
    T_datos=integer;

var
    Vector_Ori, Vector_Cop: T_vector;
    Limite:t_datos;
    opcion: integer;
	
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
        Numero:= Random(1000);
        V[j]:=Numero;
        Inc(Lim);
    End;
End;

Procedure Copiar_Vector(V_Ori: T_vector; Var V_Cop: T_vector; Lim:T_datos);
Var 
    j: T_datos;
Begin
    For j := 1 to Lim do
        V_Cop[j] := V_Ori[j];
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
    end; 
    writeln;
end;

Procedure Burbuja(Var Vec: T_vector; Lim:T_datos);
Var 
    i,j, Aux: T_datos;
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

procedure Burbuja_mejorado(Var Vec: T_vector; Lim:T_datos);
var orden:boolean;
j,aux:T_datos;
begin
     orden:=false; 
     while orden<>true do
     begin
          orden:=true;
          for j:=1 to Lim - 1 do
          begin
               if Vec[j]>Vec[j+1] then  
               begin
                    orden:=false; 
                    aux:=Vec[j];            		
                    Vec[j]:=Vec[j+1];
                    Vec[j+1]:=aux;
               end;
          end;
     end;
end;

Procedure Seleccion(Var Vec: T_vector; Lim:T_datos);
Var 
    i, j, Aux, Posc:T_datos;
Begin
    For i := 1 to Lim - 1 do
    Begin
        Posc := i;
        For j := i + 1 to Lim do
        Begin
            If Vec[j] < Vec[Posc] then
                Posc := j;
        End;
        Aux := Vec[Posc];
        Vec[Posc] := Vec[i];
        Vec[i] := Aux;
    End;
End;

Procedure Insercion(Var Vec: T_vector; Lim:T_datos);
Var 
    i, j, Aux: T_datos;
Begin
    For i := 2 to Lim do
    Begin
        Aux := Vec[i];
        j:= i - 1;
        While (j > 0) and (Vec[j] > Aux) do
        Begin
            Vec[j + 1] := Vec[j];
            Dec(j);
        End;
        Vec[j + 1] := Aux;
    End;
End;

Procedure Menu;
Begin
    Repeat
        clrscr;
		writeln('Seleccione el metodo de ordenamiento:');
		writeln('1. Burbuja - 2. Burbuja mejorado - 3. Seleccion - 4. Insercion - 5. Salir');
		write('Opcion: ');
		readln(opcion);
		clrscr;   
        case opcion of
            1: begin
				writeln('Metodo de Ordenamiento: Burbuja.');
                Copiar_Vector(Vector_Ori, Vector_Cop, Limite);
                Listar_Vector(Vector_Ori, Limite);
                Burbuja(Vector_Cop, Limite);
                writeln('- Vector Ordenado');
                Listar_Vector(Vector_Cop, Limite);
                readkey;
               end;
            2: begin
				writeln('Metodo de Ordenamiento: Burbuja Mejorado.');
                Copiar_Vector(Vector_Ori, Vector_Cop, Limite);
                Listar_Vector(Vector_Ori, Limite);
                Burbuja_mejorado(Vector_Cop, Limite);
                writeln('- Vector Ordenado');
                Listar_Vector(Vector_Cop, Limite);
                readkey;
               end;              
            3: begin
				writeln('Metodo de Ordenamiento: Seleccion.');
                Copiar_Vector(Vector_Ori, Vector_Cop, Limite);
				Listar_Vector(Vector_Ori, Limite);
				writeln('- Vector Ordenado');
                Seleccion(Vector_Cop, Limite);
                Listar_Vector(Vector_Cop, Limite);
                readkey;
               end;
            4: begin
				writeln('Metodo de Ordenamiento: Insercion.');
                Copiar_Vector(Vector_Ori, Vector_Cop, Limite);
				Listar_Vector(Vector_Ori, Limite);
                writeln('- Vector Ordenado');
                Insercion(Vector_Cop, Limite);
                Listar_Vector(Vector_Cop, Limite);
                readkey;            
               end;
            5: writeln('Saliendo...');
        else
            writeln('Opción invalida, intente de nuevo.');
        end;
    until opcion = 5;
end;

begin
    Inicializar(Vector_Ori, Limite);
    Inicializar(Vector_Cop, Limite);
    Cargar_Vector(Vector_Ori, Limite);
    Menu;
	readkey;
end.
