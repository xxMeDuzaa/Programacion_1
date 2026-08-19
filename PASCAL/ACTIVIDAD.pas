//Se tienen los datos de los aportes mensuales de una obra social,
//a.	Cargar los datos hasta que le usuario desee
//b.	Listado ordenado
//c.	Verificar si hay algún monto de 400mil pesos (búsqueda binaria) en caso de tener mas de un valor igual contar cuantos repetidos hay y listar mostrando la posición de cada uno
//d.	Promedio de todos los elementos cargados
//e.	Mostrar el mayor monto del vector

Program obra_social;
uses crt;
const
     n=10;
type
    tvector =array [1..n] of real;
    tdato = integer;
var
   vector: tvector;
   limite, posicion: tdato;
   promedio: real;
   opcion: char;
   texto: string;

procedure inicializar (var vec:tvector; var lim:tdato);
var i:tdato;
begin
     lim:=0;
     for i:= 1 to n do
         vec[i]:=0;
end;
procedure cargar (var vec:tvector; var lim:tdato);
var aux:tdato;
var opc:char;
begin
     if lim<n then
     begin
          writeln ('quiere ingresar un valor (s/n)');
          readln (opc);
     end
     else
         writeln ('El vector esta completo');
     while (opc='s') and (lim<=n) do
           begin
                lim:=lim+1;
                writeln ('ingrese un numero al vector: ');
                readln (aux);
                vec[lim]:= aux;
           end;
     if lim<n then
     begin
          writeln ('quiere ingresar un valor (s/n)');
          readln (opc);
     end
     else
         writeln ('El vector esta completo');
end;
procedure burbuja (var vec:tvector; lim:tdato);
var i,j,aux:tdato;
begin
     for i:=1 to lim -1 do
         for j:=1 to lim - i do
         if vec[j] > vec[j+1] then
         begin
              aux:=vec[j];
              vec[j]:= vec[j+1];
              vec[j+1]:=aux;
         end;
end;
procedure buscar (vec:tdato; lim, bus: tdato; var pos:tdato);
var primero, ultimo, medio, c:tdato;
begin
     primero:=1;
     ultimo:=lim;
     pos:=0;
     while (pos=0) and (primero<=ultimo) do
     begin
     medio:= (primero + ultimo) div 2;
     if (vec[medio]=bus) then
        pos:=medio
     else
         if vec[medio]>bus then
            ultimo:=(medio-1);
         else
             primero:=medio+1;
     end;
     if pos<>0 then
     begin
          while bus=vec[pos-1] and pos>1 do
          begin
               pos:=pos-1
          end;
          while bus=vec[pos] and pos<lim do
          begin
               c:=c+1
               writeln ('en ', pos, 'hay un monto de ', v[pos]);
               pos:=pos+1
          end;
     else
         writeln ('No esta el buscado');
     end;
end;
procedure promedio (vec:tvector;lim:tdato; var prom:real);
var


procedure mayor ();


procedure mostrar(vec:tvector; lim:integer);
var i:integer;
begin
     for i:=1 to lim do
     begin
         write (vec[i]);
     end;
end;
procedure menu (tex:string);
begin

     writeln('--------Menu Principal---------');
     writeln('-------1-Inicializar-----------');
     writeln('-------2-Cargar----------------');
     writeln('-------3-Ordenar---------------');
     writeln('-------4-buscado---------------');
     writeln('-------5-Promedio--------------');
     writeln('-------6-Mayor-----------------');
     writeln('-------7-Listar----------------');
     writeln('-------8-menu------------------');
     writeln('-------0-Salir-----------------');
     repeat
     write('ingrese la opcion que desea ejecutar: ');
       readln(opcion);
        case opcion of
	       '1':Inicializar (vector, limite);
	       '2':Cargar (vector, limite);
           '3':burbuja(vector, limite);
           '4':begin
                    writeln('Ingrese un numero a buscar');
                    readln (Buscado)
                    buscar(vector, limite);
               end;
           '5':mostrar(vector, limite);
           '6':promedio(vector, limite);
           '7':mayor(vector, limite);
           '8':menu(texto);
        end;
        until opcion='0';

end;





begin
CLRSCR;
       menu(texto);
READKEY;
end.
