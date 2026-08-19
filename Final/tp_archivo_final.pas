unit tp_archivo_final;


interface
const
	ruta='cordinador.dat';
	maxregistros=100;
	
type
	cordinador=record
		apell_nomb:string[60];
		barrio:string[30];
		luminarias:byte;
		ramas:byte;
		postes:byte;
		sueldo: real;
    end;
    
    fichero_c=file of cordinador;
    
var
	archivo_c:fichero_c;
	registro_c:cordinador;
	
	
	
procedure crear_archivo (var archivo:file; ruta_arch:string);	
procedure agregar_persona(var arch: fichero_c; ruta_arch: string);
procedure mostrar_personas(var arch: fichero_c; ruta_arch: string);
procedure burbuja_nombre(var arch: fichero_c; ruta_arch: string);
procedure buscar_persona(var arch: fichero_c; ruta_arch: string);
procedure mostrar_menu;



implementation
uses crt;

procedure crear_archivo (var archivo:file; ruta_arch:string);
begin
     assign(archivo, ruta_arch);
     {$I-}
     reset (archivo);
     {$I-}
     if ioresult<>0 then
     begin
          writeln(ruta_arch, '.No existe. Se creara el arcchivo.');
          rewrite (archivo);
     end
     else
     begin
          writeln ('Cargando: ',ruta_arch);
     end;
     close(archivo);
     read();
end;

procedure agregar_persona(var arch: fichero_c; ruta_arch: string);
begin
	assign(arch, ruta_arch);
    {$I-}
	reset(arch);
    {$I+}
    if ioresult <> 0 then
    begin
         writeln('Error: El archivo no existe. Use opcion "1" para crearlo.');
         exit;
    end;
	seek(arch, filesize(arch));
	with registro_c do
	begin
		writeln('Ingrese el nombre y apellido');
        readln (apell_nomb);
        writeln('Ingrese el barrio');
        readln (barrio);
        writeln('Ingrese la cantidad de luminarias quebradas');
        readln (luminarias);
        writeln('Ingrese la cantidad de ramas en las esquinas');
        readln (ramas);
        writeln('Ingrese la cantidad de postes torcidos');
        readln (postes);
        writeln('Ingrese el sueldo que cobra');
        readln (sueldo);
	end;
	write(arch, registro_c);
 close(arch);
	writeln('Persona agregada exitosamente.');
 read();
end;

procedure mostrar_personas(var arch: fichero_c; ruta_arch: string);
begin
	assign(arch, ruta_arch);
	reset(arch);
	while not eof(arch) do
	begin
      read(arch, registro_c);
      with registro_c do
      begin
          writeln ('Nombre y Apellido: ', apell_nomb);
          writeln ('Pertenece al barrio: ', barrio);
          writeln ('Cantidad de luminarias quebradas: ', luminarias);
          writeln ('Cantidad de ramas en las esquinas: ', ramas);
          writeln ('Cantidad de postes torcidos: ', postes);
          writeln ('Sueldo: $', sueldo:2:2);
          writeln ('-------------------');
     end;
	end;
	close(arch);
 readln();
end;

procedure burbuja_nombre(var arch: fichero_c; ruta_arch: string);
var
    reg1, reg2, aux: cordinador;
    i, j: integer;
begin
    Assign(arch, ruta_arch);
    Reset(arch);
    for i := 0 to FileSize(arch) - 2 do
    begin
        for j := 0 to FileSize(arch) - i - 2 do
        begin
            Seek(arch, j);
            Read(arch, reg1);
            Seek(arch, j + 1);
            Read(arch, reg2);
            if reg1.apell_nomb > reg2.apell_nomb then
            begin
                aux := reg1;
                Seek(arch, j);
                Write(arch, reg2);
                Seek(arch, j + 1);
                Write(arch, aux);
            end;
        end;
    end;
    Close(arch);
    WriteLn('Archivo ordenado por nombre y apellido.');
end;

procedure buscar_persona(var arch: fichero_c; ruta_arch: string);
var
	nom_buscado: string;
	encontrado: boolean;
begin
	assign(arch, ruta_arch);
	reset(arch);
	encontrado := false;
	write('Ingrese el nombre de la persona a buscar: '); readln(nom_buscado);
	while not eof(arch) and not encontrado do
	begin
		read(arch, registro_c);
		if registro_c.apell_nomb= nom_buscado then
		begin
			with registro_c do
			begin
				writeln ('Nombre y Apellido: ', apell_nomb);
				writeln ('Pertenece al barrio: ', barrio);
				writeln ('Cantidad de luminarias quebradas: ', luminarias);
				writeln ('Cantidad de ramas en las esquinas: ', ramas);
				writeln ('Cantidad de postes torcidos: ', postes);
				writeln ('Sueldo: $', sueldo:2:2);
			end;
			encontrado := true;
		end;
	end;
	if not encontrado then
		writeln('Persona con nombre ', nom_buscado, ' no encontrada.');
	close(arch);
             readln();
end;

procedure mostrar_menu ();
begin
     writeln('===============================');
     writeln('      MENU DE OPCIONES         ');
     writeln('===============================');
     writeln('  1. Crear archivo');
     writeln('  2. Agregar persona');
     writeln('  3. Mostrar personas');
     writeln('  4. Ordenar por nombre');
     writeln('  5. Buscar persona');
     writeln('  0. Salir');
     writeln('===============================');
end;

begin
end.
