//2. Realiza un procesimiento tal que dada una matriz de n filas por m columnas
//con los datos de los montos de los pasajes de empresas de colectivos desde
//Paraná a distintas ciudades de la provincia:
//A- Calcule y muestre el monto del pasaje de la empresa XY a Villaguay.
//B- Muestre además la empresa más barata para llegar a Concepción del Uruguay desde la capital de la provincia.
program PasajesEmpresas;
uses crt;

const
    n = 3; { Número de empresas de colectivos }
    m = 3; { Número de ciudades }

type
    mt = array[1..n, 1..m] of real;

var
    matriz: mt;
    monto_pasaje: real;
    empresa_barata: integer;
    empresaXY, villaguay, concepcion: integer;

procedure inicialista(var mat: mt);
var
    fila, columna: integer;
begin
    for fila := 1 to n do
        for columna := 1 to m do
            mat[fila, columna] := 0;
end;

procedure cargar(var mat: mt);
var
    fila, columna: integer;
begin
    for fila := 1 to n do
    begin
        writeln('Cargando datos para la empresa ', fila, ':');
        for columna := 1 to m do
        begin
            writeln('Ingrese el monto del pasaje a la ciudad ', columna);
            read(mat[fila, columna]);
        end;
    end;
end;

procedure mostrar(mat: mt);
var
    fila, columna: integer;
begin
    for fila := 1 to n do
    begin
        for columna := 1 to m do
        begin
            write(mat[fila, columna]:8:2, ' ');
        end;
        writeln;
    end;
end;

procedure calcularMontoVillaguay(mat: mt; var monto: real);
var
    fila, columna: integer;
begin
    monto := -1;
    for fila := 1 to n do
    begin
        if fila = empresaXY then
        begin
            for columna := 1 to m do
            begin
                if columna = villaguay then
                begin
                    monto := mat[fila, columna];
                    exit;
                end;
            end;
        end;
    end;
end;

procedure empresaMasBarataConcepcion(mat: mt; var empresa: integer);
var
    fila: integer;
    min: real;
begin
    min := -1;
    empresa := -1;
    
    for fila := 1 to n do
    begin
        if (mat[fila, concepcion] > 0) and ((min = -1) or (mat[fila, concepcion] < min)) then
        begin
            min := mat[fila, concepcion];
            empresa := fila;
        end;
    end;
end;

begin
    clrscr;
    writeln('Ingrese el número de la empresa XY: ');
    readln(empresaXY);
    writeln('Ingrese el índice de la ciudad Villaguay: ');
    readln(villaguay);
    writeln('Ingrese el índice de la ciudad Concepción del Uruguay: ');
    readln(concepcion);
    
    inicialista(matriz);
    cargar(matriz);
    mostrar(matriz);

    calcularMontoVillaguay(matriz, monto_pasaje);
    if monto_pasaje <> -1 then
        writeln('El monto del pasaje de la empresa XY a Villaguay es: ', monto_pasaje:8:2)
    else
        writeln('No se encontró el pasaje de la empresa XY a Villaguay.');
    
    empresaMasBarataConcepcion(matriz, empresa_barata);
    if empresa_barata <> -1 then
        writeln('La empresa más barata para llegar a Concepción del Uruguay es la empresa ', empresa_barata)
    else
        writeln('No se encontró pasaje a Concepción del Uruguay.');
    
READKEY;
end.
