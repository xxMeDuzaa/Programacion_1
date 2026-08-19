//Realizar la declaración de tipo registro para un automóvil:
//los campos son marca, modelo, año, color, Nº de puertas y precio
program punto2_tp10;
uses crt;

type
    automovil=record
    marca:string[30];
    modelo:string[30];
    an:integer;
    color: string[30];
    puertas:integer;
    precio:real;
    end;

var
   registro:automovil;

procedure inicializar (var reg:automovil);
begin
     with reg do
     begin
          marca:=' ';
          modelo:=' ';
          an:=0;
          color:=' ';
          puertas:=0;
          precio:=0.00;
     end;
end;
procedure cargar (var reg:automovil);
begin
     with reg do
     begin
         writeln ('ingrese la marca del auto');
         readln (marca);
         writeln ('ingrese el modelo del auto');
         readln (modelo);
         writeln ('ingrese el año del auto');
         readln (an);
         writeln ('ingrese el color del auto');
         readln (color);
         writeln ('ingrese la cantidad de puertas del auto');
         readln (puertas);
         writeln ('ingrese el precio del auto');
         readln (precio);
     end;
end;
procedure mostrar (reg:automovil);
begin
     with reg do
     begin
          writeln ('La marca del auto es: ', marca);
          writeln ('el modelo es: ', modelo);
          writeln ('El año es: ',an);
          writeln ('Es de color: ', color);
          writeln ('cantidad de puertas del auto: ', puertas);
          writeln ('el precio del auto es de: ', precio:2:2);
     end;
end;



begin
     inicializar (registro);
     cargar (registro);
     mostrar (registro);
readkey;
end.
