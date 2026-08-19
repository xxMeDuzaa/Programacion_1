//Escribir una declaración de tipo registro que almacene la sig. información sobre un disco de audio:
//título, autor, año de publicación y duración en segundos.
program Punto1_tp10;
uses crt;

type
tcadena=string[30];

    disco= record
    titulo: string;
    autor: tcadena;
    publicacion: integer;
    duracion: real;
    end;

var
   registro:disco;

procedure inicializar (var reg:disco);
begin
     with reg do
     begin
          titulo:= '';
          autor:= ' ';
          publicacion:=0;
          duracion:=0.00;
     end;
end;
procedure cargar (var reg:disco);
begin
     with reg do
     begin
          writeln ('Ingrese el titulo del disco');
          readln (titulo);
          writeln ('Ingrese el autor del disco');
          readln (autor);
          writeln ('Ingrese el año de publicacion');
          readln (publicacion);
          writeln ('Ingrese la duracion');
          readln (duracion);
     end;
end;
procedure mostrar (reg:disco);
begin
     with reg do
     begin
          writeln ('El titulo del audio es: ', titulo);
          writeln ('El autor es: ', autor);
          writeln ('El año de publicacion es: ', publicacion);
          writeln ('La duracion del audio es de: ', duracion:2:2);
     end;
end;


begin
     inicializar(registro);
     cargar(registro);
     mostrar(registro);
readkey;
end.
