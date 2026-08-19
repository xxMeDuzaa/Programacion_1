// 4- Escribir un programa que lea los valores de c/campo de un registro de stock de un almacén. Los campos son:
//- Cod_art: integer;
//- Descripción: string [30];
//- Cantidad: word; (0 ..65535)
//- Precio_unitario: real;
//Se pide además:
//a- Cargar datos hasta que el cod_art = 0.
//b- Mostrar del artículo más caro, cantidad en existencia.
//c- Dado un cod_articulo ver si existe.
//d- Mostrar si este almacén vende queso “Don Bautista”.
//e- Mostrar el artículo con menor existencia.
//f- Mostrar cual es el artículo más barato.


program ej4;
uses crt;

const
     N=1000;

type
    registro= record
    cod_art: integer;
    descripcion: string[30];
    cantidad: word;
    precio_unitario: real;
    end;

    t_vector=array[1..N] of registro;

var
   regg: registro;
   vector: t_vector;
   limite: integer;


procedure inicializar_reg(var reg: registro);
begin
     with reg do
     begin
                cod_art:=0;
                descripcion:=' ';
                cantidad:=0;
                precio_unitario:=0;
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
                writeln('Ingrese codigo del articulo: ');
                readln(cod_art);

                if cod_art <> 0 then    //a- Cargar datos hasta que el cod_art = 0.
                begin
                     writeln('Ingrese descripcion: ');
                     readln(descripcion);
                     writeln('Ingrese cantidad: ');
                     readln(cantidad);
                     writeln('Ingrese precio unitario: ');
                     readln(precio_unitario);
                end;
     end;
end;

procedure cargar_vec(var v: t_vector; var lim: integer);
var i: integer;
begin
           for i:= 1 to N do
           begin
                writeln('Articulo ',i,':');
                cargar_reg(v[i]);
                if v[i].cod_art=0 then break;
                lim:=lim+1;
           end;
end;


procedure mostrar_reg(reg: registro);
begin
     with reg do
     begin
                writeln('Codigo: ',cod_art);
                writeln('Descripcion: ',descripcion);
                writeln('Cantidad en stock: ',cantidad);
                writeln('Precio unitario: $',precio_unitario:2:2);
     end;
end;

procedure mostrar_vec(v: t_vector; lim: integer);
var i: integer;
begin
     for i:= 1 to lim do
     begin
          writeln('-----------------');
          writeln('-- Articulo ',i,' --');
          mostrar_reg(v[i]);
     end;
end;

procedure articulo_caro(var v: t_vector; lim: integer);      //b- Mostrar del artículo más caro, cantidad en existencia.
var i, pos_caro: integer;
var precio_max: real;
begin
     precio_max:=v[1].precio_unitario;
     pos_caro:=1;
     for i:= 2 to lim do
     begin
          if v[i].precio_unitario>precio_max then
          begin
               precio_max:=v[i].precio_unitario;
               pos_caro:=i;
          end;
     end;
     writeln('************');
     writeln('La cantidad en stock del articulo mas caro es: ',v[pos_caro].cantidad);
end;

procedure codigo_buscado(v: t_vector; lim: integer);
var i, cod_busc: integer;
    existe: boolean;
begin
     writeln('Ingrese el codigo del articulo que desea buscar: ');
     readln(cod_busc);
     existe:=false;
     for i:= 1 to lim do
     begin
          if v[i].cod_art=cod_busc then
          begin
               writeln('El codigo ',cod_busc,' existe');
               existe:=true;
          end;
     end;
     if not existe then
     writeln('El codigo ',cod_busc,' no existe');
end;

procedure queso_bauti(v: t_vector; lim: integer);
var i: integer;
    vende: boolean;
begin
     vende:=false;
     for i:= 1 to lim do
     begin
          if v[i].descripcion='queso don bautista' then
          begin
               writeln('El almacen vende queso "Don Bautista"');
               vende:=true;
          end;
     end;
     if not vende then
     writeln('El almacen no vende queso "Don Bautista"');
end;

procedure menor_stock(v: t_vector; lim: integer);
var i, stock_min, pos_min: integer;
begin
     stock_min:=v[1].cantidad;
     pos_min:=1;
     for i:= 2 to lim do
     begin
          if v[i].cantidad<stock_min then
          begin
               stock_min:=v[i].cantidad;
               pos_min:=i;
          end;
     end;
     writeln('El articulo con menos stock es el ',pos_min);
end;

procedure articulo_barato(v: t_vector; lim: integer);
var i, pos_barato: integer;
    art_barat: real;
begin
     art_barat:=v[1].precio_unitario;
     pos_barato:=1;
     for i:= 2 to lim do
     begin
          if v[i].precio_unitario<art_barat then
          begin
               art_barat:=v[i].precio_unitario;
               pos_barato:=i;
          end;
     end;
     writeln('El articulo mas barato es el ',pos_barato);
end;

begin
     inicializar_vec(vector, limite);
     cargar_vec(vector, limite);
     writeln ('--------------Listado-------------------');
     mostrar_vec(vector, limite);
     writeln ('--------------------------------------------------------------');
     articulo_caro(vector, limite);
     writeln ('--------------------------------------------------------------');
     codigo_buscado(vector, limite);
     writeln ('--------------------------------------------------------------');
     queso_bauti(vector, limite);
     writeln ('--------------------------------------------------------------');
     menor_stock(vector, limite);
     writeln ('--------------------------------------------------------------');
     articulo_barato(vector, limite);
     writeln ('--------------------------------------------------------------');
     writeln('Integrantes: Colazo, Ana Lucia y Mas Duarte, Maria Melina');
     readkey;
end.
