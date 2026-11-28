/*
  @author jcoreaa@unah.hn 20231003748
  @author acxel.canales@unah.hn 20241000716
  @author janior.barahona@unah.hn 20221003748
  @version v0.2.4
  @date 20/11/26
*/

/*
tipo_destino(Id,Nombre).
tipo_transporte(Id,Nombre).
destino(Id,Nombre,TipoId,Zona,LimitePersonas).
duracion_destino(DestinoId, Minutos).
guia(Id,Nombre,Idioma).
estacion(Id,Nombre,Zona).
linea(Id,Nombre,TipoTransporteId,EstacionOrigenId,EstacionDestinoId).
salida(HoraSalida,Duracion).
salida_linea(HoraSalida, LineaId, Duracion).
conexion(DestinoOrigenId,DestinoFinalId,Minutos).
perfil(Id,Nombre).
turista(Id,Nombre,PerfilId,GuiaId).
visita(TuristaId,ListaDestinosId).
grupo(Id,guiaId,Tamano).
horario_grupo(GrupoId, HoraInicio).
duracionMaxVisita(50).
*/


tipo_destino(1,historico).
tipo_destino(2,naturaleza).
tipo_destino(3,cultural).
tipo_destino(4,divertido).
tipo_destino(5,casual).

tipo_transporte(1,'bus urbano').
tipo_transporte(2,particular).
tipo_transporte(3,taxi).

perfil(1,familiar).
perfil(2,personal).
perfil(3,romantico).

guia(1, 'Jose', español).
guia(2, 'Janior', ingles).
guia(3, 'Acxel', italiano).

destino(1,'Santa Lucia',3,occidente,20).
destino(2, 'Basílica de Suyapa',1, suyapa, 50).
destino(3, 'Cristo del Picacho',2,picacho, 30).
destino(4,'Parque Aurora',4,norte,30).
destino(5,'Museo',1,centro,25).
destino(6, 'Tatumbla',3,oriente,22).
destino(7, 'Valle de Angeles',4,occidente,20).
destino(8, 'La Tigra', 2, norte, 35).

duracion_destino(1, 35).
duracion_destino(2, 45).
duracion_destino(3, 50).
duracion_destino(4, 40).
duracion_destino(5, 30).
duracion_destino(6, 35).
duracion_destino(7, 40).
duracion_destino(8, 50).

estacion(1, 'Centro', centro).
estacion(2, 'Suyapa', suyapa).
estacion(3, 'El Picacho', picacho).
estacion(4, 'Estacion Norte', norte).
estacion(5, 'Terminal Oriente', oriente).
estacion(6, 'Parada Occidente', occidente).

linea(1, 'Ruta Centro - Suyapa', 1, 1, 2).
linea(2, 'Ruta Centro - Picacho', 1, 1, 3).
linea(3, 'Expreso Oriente', 2, 1, 5).
linea(4, 'Taxi Directo Norte', 3, 2, 4).
linea(5, 'Ruta Occidente', 1, 1, 6).

salida(800, 30).
salida(930, 45).
salida(1100, 25).
salida(1400, 40).
salida(1600, 35).

salida_linea(800, 1, 30).
salida_linea(930, 2, 45).
salida_linea(1100, 3, 25).
salida_linea(1400, 4, 40).
salida_linea(1600, 5, 35).

conexion(5, 2, 20).
conexion(5, 3, 25).
conexion(5, 1, 30).
conexion(2, 6, 35).
conexion(2, 5, 20).
conexion(3, 4, 40).
conexion(3, 5, 25).
conexion(4, 8, 30).
conexion(4, 3, 40).
conexion(1, 6, 45).
conexion(1, 5, 30).
conexion(6, 7, 25).
conexion(6, 2, 35).
conexion(7, 6, 25).
conexion(7, 1, 40).
conexion(8, 4, 30).
conexion(8, 3, 35).

turista(1, 'Carlos', 1, 1).
turista(2, 'Elena', 3, 2).
turista(3, 'Marco', 2, 3).
turista(4, 'Sofia', 1, 1).
turista(5, 'David', 2, 2).
turista(6, 'Valeria', 3, 1).
turista(7, 'Andres', 1, 2).
turista(8, 'Camila', 2, 3).
turista(9, 'Luis', 3, 3).
turista(10, 'Fernanda', 1, 1).
turista(11, 'Diego', 2, 2).
turista(12, 'Paola', 3, 1).

visita(1, [5, 2, 6]).
visita(2, [3, 1, 6]).
visita(3, [5, 3, 4, 8]).
visita(4, [2, 4, 7]).
visita(5, [1, 6, 7]).
visita(6, [5, 2, 1]).
visita(7, [3, 4, 8]).
visita(8, [6, 7, 2]).
visita(9, [1, 5, 3]).

grupo(1, 1, 15).
grupo(2, 2, 8).
grupo(3, 3, 22).
grupo(4, 1, 35).

horario_grupo(1, 800).
horario_grupo(2, 930).
horario_grupo(3, 1100).
horario_grupo(4, 1400).

duracionMaxVisita(50).

conectados(A, B) :-
    conexion(A, B, _),
        A \= B.

ruta_valida([_]).
ruta_valida([A, B | Resto]) :-
    conexion(A, B, Minutos),
    tiempo_valido(Minutos),
    ruta_valida([B | Resto]).

ruta_lista([D], [D]).
ruta_lista([A, B | Resto], Ruta) :-
    camino(A, B, [A], Tramo),
    ruta_lista([B | Resto], [_ | Cola]),
    unir_tramo(Tramo, Cola, Ruta).

ruta_limpia(Inicio, Fin, Ruta) :-
    camino(Inicio, Fin, [Inicio], Ruta),
    sin_repetidos(Ruta).

ruta_turista(T, Ruta) :-
    visita(T, Lista),
    ruta_lista(Lista, Ruta),
    ruta_valida(Ruta).

mostrar_ruta(T, Pasos) :-
    ruta_turista(T, Ruta),
    mostrar_pasos(Ruta, Pasos).

tiempo_conexion_ruta([_], 0).
tiempo_conexion_ruta([A, B | Resto], Total) :-
    conexion(A, B, Minutos),
    tiempo_conexion_ruta([B | Resto], RestoMin),
    Total is Minutos + RestoMin.

tiempo_total_ruta(Ruta, Total) :-
    tiempo_conexion_ruta(Ruta, TiempoTramos),
    duracion_visitas_ruta(Ruta, TiempoVisitas),
    Total is TiempoTramos + TiempoVisitas.

duracion_visitas_ruta([], 0).
duracion_visitas_ruta([D | Resto], Total) :-
    duracion_destino(D, Dur),
    duracion_visitas_ruta(Resto, RestoDur),
    Total is Dur + RestoDur.

tipos_de_ruta([], []).
tipos_de_ruta([D | Resto], Tipos) :-
    destino(D, _, TipoId, _, _),
    tipos_de_ruta(Resto, TiposResto),
    agregar_tipo(TipoId, TiposResto, Tipos).

agregar_tipo(TipoId, TiposResto, TiposResto) :-
    member(TipoId, TiposResto).

agregar_tipo(TipoId, TiposResto, [TipoId | TiposResto]) :-
    \+ member(TipoId, TiposResto).

variedad_tipos(Ruta, Cantidad) :-
    tipos_de_ruta(Ruta, Tipos),
    length(Tipos, Cantidad).

sin_repetidos([]).
sin_repetidos([X | Xs]) :-
    \+ member(X, Xs),
    sin_repetidos(Xs).

sin_colision(G1, G2) :-
    ocupacion(G1, DestinoId, Inicio1, Dur1),
    ocupacion(G2, DestinoId, Inicio2, Dur2),
    sin_colision(G1, G2, DestinoId, Inicio1, Dur1, Inicio2, Dur2).

sin_colision(G1, G2, _, Inicio1, Dur1, Inicio2, Dur2) :-
    G1 \= G2,
    Fin1 is Inicio1 + Dur1,
    Fin2 is Inicio2 + Dur2,
    (Fin1 =< Inicio2 ; Fin2 =< Inicio1).

respeta_capacidad(GrupoId, DestinoId) :-
    grupo(GrupoId, _, Tamano),
    destino(DestinoId, _, _, _, LimitePersonas),
    Tamano =< LimitePersonas.

destinos_relacionados(D, R) :-
    destino(D, _, _, _, _),
    destino(R, _, _, _, _),
    visita(_, ListaDestinos),
    member(D, ListaDestinos),
    member(R, ListaDestinos),
    D \= R.

turistas_de_guia(G, T) :-
    turista(T, _, _, G).

destinos_de_turista(T, D) :-
    visita(T, ListaDestinos),
    member(D, ListaDestinos).

frecuencia_destino(D, N) :-
    destino(D, _, _, _, _),
    findall(1, (visita(_, ListaDestinos), member(D, ListaDestinos)), Visitas),
    length(Visitas, N).

unir_tramo([], Cola, Cola).
unir_tramo([X | Xs], Cola, [X | Resto]) :-
    unir_tramo(Xs, Cola, Resto).

no_esta(_, []).
no_esta(X, [Y | Cola]) :-
    X \= Y,
    no_esta(X, Cola).

camino(B, B, _, [B]).
camino(A, B, Visitados, [A | Resto]) :-
    A \= B,
    conexion(A, C, Minutos),
    duracionMaxVisita(Max),
    Minutos =< Max,
    no_esta(C, Visitados),
    camino(C, B, [C | Visitados], Resto).

mostrar_pasos([], []).
mostrar_pasos([_], []).
mostrar_pasos([A, B | Resto], [paso(NombreA, NombreB, Minutos) | PasosResto]) :-
    conexion(A, B, Minutos),
    destino(A, NombreA, _, _, _),
    destino(B, NombreB, _, _, _),
    mostrar_pasos([B | Resto], PasosResto).

tiempo_valido(Minutos) :-
    duracionMaxVisita(Max),
    Minutos =< Max.

ocupacion(GrupoId, DestinoId, Inicio, Duracion) :-
    grupo(GrupoId, _, _),
    horario_grupo(GrupoId, Inicio),
    duracion_destino(DestinoId, Duracion).

elegir_mejor([Actual], Actual).
elegir_mejor([ruta_info(V1, T1, R1) | Resto], Mejor) :-
    elegir_mejor(Resto, ruta_info(V2, T2, R2)),
    (
        V1 > V2 -> Mejor = ruta_info(V1, T1, R1)
    ;   V1 =:= V2, T1 < T2 -> Mejor = ruta_info(V1, T1, R1)
    ;   Mejor = ruta_info(V2, T2, R2)
    ).

candidatos(Inicio, Fin, Ruta) :-
    ruta_limpia(Inicio, Fin, Ruta).

filtro_capacidad(_, []).
filtro_capacidad(GrupoId, [D | Resto]) :-
    respeta_capacidad(GrupoId, D),
    filtro_capacidad(GrupoId, Resto).

filtro_colision(_, []).
filtro_colision(GrupoId, [D | Resto]) :-
    ocupacion(GrupoId, D, Ini1, Dur1),
    \+ hay_choque(GrupoId, D, Ini1, Dur1),
    filtro_colision(GrupoId, Resto).

hay_choque(G1, DestinoId, Ini1, Dur1) :-
    ocupacion(G2, DestinoId, Ini2, Dur2),
    G1 \= G2,
    Fin1 is Ini1 + Dur1,
    Fin2 is Ini2 + Dur2,
    \+ (Fin1 =< Ini2 ; Fin2 =< Ini1).

ruta_valida_grupo(GrupoId, Inicio, Fin, Ruta) :-
    candidatos(Inicio, Fin, Ruta),
    filtro_capacidad(GrupoId, Ruta),
    filtro_colision(GrupoId, Ruta).

seleccionar_ruta(GrupoId, Inicio, Fin, MejorRuta, Variedad, Tiempo) :-
    findall(ruta_info(V, T, R),
        (
            ruta_valida_grupo(GrupoId, Inicio, Fin, R),
            variedad_tipos(R, V),
            tiempo_total_ruta(R, T)
        ),
        Lista
    ),
    Lista \= [],
    elegir_mejor(Lista, ruta_info(Variedad, Tiempo, MejorRuta)).

detalle_salida_linea(HoraSalida, LineaId, NombreLinea, TipoNombre, Duracion) :-
    salida(HoraSalida, Duracion),
    salida_linea(HoraSalida, LineaId, Duracion),
    linea(LineaId, NombreLinea, TipoId, _, _),
    tipo_transporte(TipoId, TipoNombre).

    candidata_grupo(N, Ruta, Variedad, Tiempo) :-
        destino(Inicio, _, _, _, _),
        destino(Fin, _, _, _, _),
        Inicio \= Fin,
        seleccionar_ruta(N, Inicio, Fin, Ruta, Variedad, Tiempo),
        length(Ruta, 3).

    usada_antes(N, Ruta) :-
        grupo(M, _, _),
        M < N,
        ruta_alternativa(M, Ruta, _, _).

    ruta_alternativa(N, Ruta, Variedad, Tiempo) :-
        grupo(N, _, _),
        findall(ruta_info(V, T, R),
            (
                candidata_grupo(N, R, V, T),
                \+ usada_antes(N, R)
            ),
            Lista
        ),
        Lista \= [],
        elegir_mejor(Lista, ruta_info(Variedad, Tiempo, Ruta)).