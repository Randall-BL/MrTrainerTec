%=================Reglas=================

% Comando para iniciar la conversacion.
iniciar:-
        % Se lee una cadena desde Stream (En este caso, desde la consola de SWI-Prolog).
        read_string(user_input, '\n', '.',_,Q),
        % Convierte un string (cadena) a minuculas y unifica el resultado con LowerCase.
        string_lower(Q,Lowercase),
        % Crea un atomo que unifica los elementos concatenados de lista.
        atomic_list_concat(List,' ',Lowercase),
        comenzarConversacionAux(List,[]).

comenzarConversacion(List, Empty):-
        saludo(List, Rest),
        trainer(Rest, Empty).

comenzarConversacion(List, Empty):-
        saludo(List, Rest),
        tiempo(Rest, Empty).

comenzarConversacion(List, Empty):-
        saludo(List, Empty).

comenzarConversacionAux(List,[]):-
        comenzarConversacion(List,[]),
        deporteUsuario(Deporte),
        nivelUsuario(Nivel),
        padecimientoUsuario(Padecimiento),
        obtenerRutina(Numero,Deporte,Padecimiento,Nivel,Dias,Rutina).

comenzarConversacionAux(List,[]):-
        write("Que dijiste? Es que no te endendi \n"),
        iniciar.

deporteUsuario(Deporte):-
        write("Hola! Que tal? \n Cuenteme, le gustaria empezar a entrenar?"), nl,
        read_string(user_input, '\n', '.', _, Q),
        string_lower(Q,Lowercase),
        atomic_list_concat(List,' ',Lowercase),
        obtenerDeporte(List,[],Deporte).

deporteUsuario(Deporte):-
        write("No te endendi. Prueba las siguientes respuestas: \n
        Si / Si correr \n"),
        deporteUsuarioAux(Deporte).

deporteUsuarioAux(Deporte):-
        write("Le gustaria empezar a entrenar?"), nl,
        read_string(user_input, '\n', '.', _, Q),
        string_lower(Q,Lowercase),
        atomic_list_concat(List,' ',Lowercase),
        obtenerDeporte(List,[], Deporte).

obtenerDeporte(List, Empty, Deporte):-
        si(List, Empty),
        write("Tengo las siguientes disciplinas:\n
        \t - Correr \n
        \t - Ciclismo \n
        \t - Natacion \n
        \t - Pesas \n"),
        listaDeportes(Deporte).

obtenerDeporte(List, Empty, Deporte):-
        no(List, Empty),
        write("Dejame saber cuando estas listo. Adios!"), nl,
        break.

obtenerDeporte(List, Empty, Deporte):-
        si(List,Rest),
        deporte(Rest,Empty),
        atomics_to_string(Rest,Deporte).

obtenerDeporte(List, Empty, Deporte):-
        querer(List,Rest),
        deporte(Rest,Empty),
        atomics_to_string(Rest,Deporte).

listaDeportes(DeporteSeleccionado):-
        read_string(user_input, '\n', '.', _, Q),
        string_lower(Q,DeporteSeleccionado),
        atomic_list_concat(Deporte, ' ',DeporteSeleccionado),
        deporte(Deporte,Empty).

padecimientoUsuario(Padecimiento):-
        write("Has tenido alguna patologia que te impida hacer ejercicio con normalidad?"), nl,
        read_string(user_input, '\n', '.', _, Q),
        string_lower(Q, Lowercase),
        atomic_list_concat(List,' ',Lowercase),
        obtenerPadecimiento(List,[], Padecimiento).

padecimientoUsuario(Padecimiento):-
        write("Perdona, no te endendi. "),
        padecimientoUsuario(Padecimiento).

obtenerPadecimiento(List, Empty, Padecimiento):-
        si(List, Rest),
        padecimiento(Rest, Empty),
        atomics_to_string(Rest, Padecimiento).

obtenerPadecimiento(List, Empty, Padecimiento):-
        si(List, Rest),
        listaPadecimientos(Padecimiento).

obtenerPadecimiento(List, Empty, Padecimiento):-
        singular(List, Rest),
        padecimiento(Rest, Empty),
        atomics_to_string(Rest, Padecimiento).
        
obtenerPadecimiento(List, Empty, Padecimiento):-
        singular(List, Rest1),
        afectacion(Rest1, Rest2),
        preposicion(Rest2, Rest3),
        padecimiento(Rest4, Empty),
        atomics_to_string(Rest4, Padecimiento).

listaPadecimientos(Padecimiento):-
        write("Cual de las siguientes?: \n
        \t -  Asmatico \n
        \t -  Cardeopata \n
        \t -  Problemas de articulaciones \n
        \t -  Afectacion de columna \n
        \t -  Ninguno"), nl,
        read_string(user_input, '\n', '.', _, Q),
        string_lower(Q, Lowercase),
        atomic_list_concat(Padecimiento,' ',Lowercase),
        padecimiento(Padecimiento, Empty).

nivelUsuario(Nivel):-
        write("Que tan frecuente practicas actividad fisica?"), nl,
        read_string(user_input, '\n', '.', _, Q),
        sub_atom(Q,0,1,Despues,Dias),
        obtenerNivel(Nivel, Dias).

obtenerNivel(Nivel, Dias):-
        nivel(Nivel, Cantidad),
        miembro(Dias, Cantidad).

% Se utiliza para determinar si un elemento X es miembro de la lista dada%

% Estructura: miembro(X, R)%
% X es un elemento y R es una lista%

% Esta regla indica que X es miembro de la lista si X es el primer elemento de la lista%
% El _ despues de | es como se respresenta el resto de la lista, pero no nos importa que elementos hay despues de X%
miembro(X, [X|_]).
% Esta regla establece que X es miembro de la lista si X es miembro del resto de la lista R%
% La estructura [_|R] significa que hay al menos un elemento, seguido por el resto de la lista R. _ representa cualquier elemento%
miembro(X,[_|R]):- miembro(X, R).

obtenerRutina(Numero, Deporte, Padecimiento, Nivel, Dias, Rutina):-
        rutina(Numero, Deporte, Padecimiento2, Nivel, Dias, Rutina),
        Padecimiento\=Padecimiento2,
        write("Tengo la siguiente rutina de ejercicios para usted"), nl,
        write("Rutina "), write(Numero), nl,
        write("Intensidad de la rutina: "), write(Nivel),
        write(" con "), write(Dias), write(" dias a la semana"), nl,
        write(Rutina),
        write("Espero haberte ayudado a encontrar una rutina adecuada para tu condicion fisica
        Recuerda hidratarte bien y comer sano."), nl,
        despedidaAux(List,[]).

obtenerRutina(Nombre, Deporte, Padecimiento, Nivel, Dias, Detalles):-
        write("Disculpa, no cuento con una rutina adecuada y que se adapte a tu condicion fisica. Gracias!"), nl,
        break.
        
despedida(List, Empty):-
        agradecimiento(List, Rest),
        trainer(Rest, Empty),
        write("Con gusto!"), nl,
        break.
        
despedida(List, Empty):-
        cantidad(List, Rest),
        agradecimiento(Rest, Empty),
        write("Con gusto!"), nl,
        break.
        
despedida(List, Empty):-
        cantidad(List, Rest1),
        agradecimiento(Rest1, Rest2),
        trainer(Rest2, Empty),
        write("Con gusto!"), nl,
        break.

despedida(List, Empty):-
        agradecimiento(List, Empty),
        write("Con gusto!"), nl,
        break.

despedidaAux(List, []) :-
        read_string(user_input, '\n', '.', _, Q),
        string_lower(Q,Lowercase),
        atomic_list_concat(List,' ',Lowercase),
        despedida(List,[]).

%=================Gramaticas libres de contexto: BNF=================

% Posibles saludos que se recibiran por parte del usuario
saludo(['hola'|S],S).
saludo(['buenos'|S],S).
saludo(['buenas'|S],S).

% Posibles tiempo del dia que se recibiran por parte del usuario
tiempo(['dias'|S],S).
tiempo(['tardes'|S],S).
tiempo(['noches'|S],S).

% Posibles tiempo del dia que se recibiran por parte del usuario
trainer(['Mr.Trainer'|S],S).
trainer(['mr.trainer'|S],S).
trainer(['mrtrainer'|S],S).
trainer(['MrTrainer'|S],S).

si(['si'|S],S).
si(['claro'|S],S).
si(['afirmativo'|S],S).
no(['no'|S],S).
no(['ninguno'|S],S).

singular(['soy'|S],S).
singular(['tengo'|S],S).
querer(['deseo'|S],S).

% Posibles deportes que se recibiran por parte del usuario
deporte(['correr'|S],S).
deporte(['ciclismo'|S],S).
deporte(['natacion'|S],S).
deporte(['pesas'|S],S).

% Posibles padecimientos que se recibiran por parte del usuario
padecimiento(['cardeopata'|S],S).
padecimiento(['articulaciones'|S],S).
padecimiento(['columna'|S],S).
padecimiento(['asmatico'|S],S).
padecimiento(['No'|S],S).
padecimiento(['no'|S],S).

afectacion(['problemas'|S],S).
afectacion(['afectacion'|S],S).
preposicion(['de'|S],S).

% Posibles frecuancias que se recibiran por parte del usuario
nivel('principiante',['0','1','2']).
nivel('intermedio',['3','4']).
nivel('avanzado',['5','6','7']).

cantidad(['muchas'|S],S).

agradecimiento(['gracias'|S],S).

%=================Hechos=================

%Rutinas

%rutina(Numero rutina, Deporte, Padecimiento, Nivel, Dias, Rutina).

rutina('#1', "correr", "no", 'principiante', 3,'
Siempre empieza con un calentamiento de 10 min y estira. \n
Recuerda tener una dieta balanceada tambien. \n
Lunes: Corre 5km de manera continua. \n
Martes: Descansa, pero sigue haciendo estiramientos.\n
Miercoles: Trote suave de 5km. \n
Jueves: Descansa, pero sigue haciendo estiramientos. \n
Viernes: Corre intensivamente 10 minutos y descansa 1 min hasta llegar a los 5 km. \n
Sabado y Domingo: Descanso completo \n
Si no puedes mantener el ritmo, trote en vez de correr.
').

rutina('#2', "correr", "no", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 10 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Corre 7 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 10 km en intervalos, alternando entre trotar y correr. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Corre 7 km de manera intensa durante 7 minutos y trota 1 min. \n
Sabado: Corre 7 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#3', "correr", "no", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 10 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Corre 10 km de manera moderada. \n
Martes: Corre 7 km de manera intensa. \n
Miercoles: Realiza 8,5 km en intervalos, alternando entre correr y sprintear. \n
Jueves: Corre 7 km de manera intensa durante 5 minutos y sprintea por 30 seg. \n
Viernes: Corre 10 km de manera moderada. \n
Sabado: Descansa completamente. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#4', "correr", "cardeopata", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Camina 3 km de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Camina 3 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Camina 3 km de manera leve durante 7 minutos y trota 30 seg. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#5', "correr", "cardeopata", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Trota 5 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Trota 5 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Corre 3 km de manera leve durante 5 minutos y trote 1 min. \n
Sabado: Corre 3 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#6', "correr", "cardeopata", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Trota 7,5 km de manera moderada. \n
Martes: Corre 5 km de manera moderada. \n
Miercoles: Corre 3 km en una zona que contega elevaciones. \n
Jueves: Corre 5 km de manera moderada durante 3 minutos y trote 45 seg \n
Viernes: Trota 7,5 km de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#7', "correr", "articulaciones", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Trota 2,5 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Camina 4 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Camina 5 km de manera leve. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#8', "correr", "articulaciones", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Trota 5 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Trota 4 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Trota 3 km de manera moderada durante 7 minutos y corre 45 seg. \n
Sabado: Corre 3 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#9', "correr", "articulaciones", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Trota 5 km de manera moderada. \n
Martes: Corre 3,5 km de manera moderada. \n
Miercoles: Corre 3 km en una zona que contega elevaciones. \n
Jueves: Corre 3,5 km de manera moderada durante 5 minutos y trote 1 min. \n
Viernes: Trota 7,5 km de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#10', "correr", "columna", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Trota 4 km de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Corre 3 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Trota 4 km de manera moderada durante 10 minutos y corre 1 min. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#11', "correr", "columna", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Trota 5 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Corre 5 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Trota 5 km de manera moderada durante 7 minutos y corre 45 seg. \n
Sabado: Corre 5 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#12', "correr", "columna", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Corre 3,5 km de manera moderada. \n
Martes: Trota 7 km de manera leve \n
Miercoles: Corre 5 km en una zona que contega elevaciones. \n
Jueves: Trota 5 km de manera moderada durante 3 minutos y corre 30 seg. \n
Viernes: Corre 3,5 km de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#13', "correr", "asmatico", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Camina 5 km de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Corre 2,5 km en una zona plana. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Trota 5 km de manera moderada durante 10 minutos y corre 1 min. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#14', "correr", "asmatico", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Trota 3 km de manera intermedia. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Corre 3,5 km en una zona plana. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Trota 5 km de manera moderada durante 10 minutos y corre 1 min. \n
Sabado: Corre 3,5 km de manera leve. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#15', "correr", "asmatico", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Trota 5 km de manera intermedia. \n
Martes: Corre 4 km en una zona plana. \n
Miercoles: Corre 2,5 km de manera intensa. \n
Jueves: Camina 7 km de manera moderada. \n
Viernes: Trota 5 km de manera moderada durante 10 minutos y corre 1 min. \n
Sabado: Descansa completamente. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#16', "ciclismo", "no", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 7 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 10 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 7,5 km en intervalos, alternando entre velocidad leve y moderada. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 10 km de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#17', "ciclismo", "no", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 10 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 14 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 12 km en intervalos, alternando entre velocidad moderada y alta. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 10 km de manera moderada durante 7 minutos y velocidad intensa 1 min. \n
Sabado: Realiza una ruta de 14 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#18', "ciclismo", "no", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 10 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 18 km de manera moderada. \n
Martes: Realiza una ruta de 15 km de manera intensa. \n
Miercoles: Realiza una ruta de 12 km en intervalos, alternando entre velocidad moderada y alta. \n
Jueves: Realiza una ruta de 15 km de manera intensa durante 5 minutos y sprintea por 30 seg. \n
Viernes: Realiza una ruta de 18 km de manera moderada. \n
Sabado: Descansa completamente. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#19', "ciclismo", "cardeopata", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 3 km de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 3 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 3 km de manera leve durante 7 minutos y velocidad moderada durante 30 seg. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#20', "ciclismo", "cardeopata", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 7 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 5 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 10 km de manera leve durante 5 minutos y trote 1 min. \n
Sabado: Realiza una ruta de 7 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#21', "ciclismo", "cardeopata", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 10 km de manera moderada. \n
Martes: Realiza una ruta de 7,5 km de manera moderada. \n
Miercoles: Realiza una ruta de 5 km en una zona que contega elevaciones. \n
Jueves: Realiza una ruta de 10 km de manera moderada durante 3 minutos y velocidad alta 25 seg \n
Viernes: Realiza una ruta de 7,5 km de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#22', "ciclismo", "articulaciones", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza una ruta de 4 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 3 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 5 km de manera leve. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#23', "ciclismo", "articulaciones", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza una ruta de 7 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 5 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 5 km de manera moderada durante 7 minutos y velocidad intensa 45 seg. \n
Sabado: Realiza una ruta de 7 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#24', "ciclismo", "articulaciones", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza una ruta de 10 km de manera moderada. \n
Martes: Realiza una ruta de 3,5 km de manera intensa. \n
Miercoles: Realiza una ruta de 5 km en una zona que contega elevaciones. \n
Jueves: Realiza una ruta de 5 km de manera moderada durante 5 minutos y sprintea 25 seg. \n
Viernes: Realiza una ruta de 7,5 km de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#25', "ciclismo", "columna", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza una ruta de 4 km de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 3 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 2,5 km de manera moderada durante 2 minutos y sprintea 15 seg. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#26', "ciclismo", "columna", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza una ruta de 5 km de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 3,5 km en una zona que contega elevaciones. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 5 km de manera moderada durante 3 minutos y sprintea 25 seg. \n
Sabado: Realiza una ruta de 5 km de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#27', "ciclismo", "columna", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza una ruta de 10 km de manera moderada. \n
Martes: Realiza una ruta de 7 km de manera leve \n
Miercoles: Realiza una ruta de 7 km en una zona que contega elevaciones. \n
Jueves: Realiza una ruta de 7 km de manera moderada durante 5 minutos y sprintea 45 seg. \n
Viernes: Realiza una ruta de 10 km de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#28', "ciclismo", "asmatico", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 5 km de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 2,5 km en una zona plana. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 5 km de manera moderada durante 5 minutos y sprintea 10 seg. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#29', "ciclismo", "asmatico", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 7 km de manera intermedia. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza una ruta de 5 km en una zona plana. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza una ruta de 5 km de manera moderada durante 3 minutos y acelera 20 seg. \n
Sabado: Realiza una ruta de 10 km de manera leve. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#30', "ciclismo", "asmatico", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza una ruta de 6,5 km de manera intermedia. \n
Martes: Realiza una ruta de 7 km en una zona plana. \n
Miercoles: Realiza una ruta de 4 km de manera intensa. \n
Jueves: Realiza una ruta de 6,5 km de manera moderada. \n
Viernes: Realiza una ruta de 10 km de manera moderada durante 2 minutos y acelera 1 min. \n
Sabado: Descansa completamente. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').


rutina('#31', "natacion", "no", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 7 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 400 metros (16 piscinas) de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 300 metros (12 piscinas) en intervalos, alternando entre 1 piscina leve y 2 moderadas. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 400 metros (16 piscinas) de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#32', "natacion", "no", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 10 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 700 metros (28 piscinas) de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 500 metros en intervalos, alternando entre entre 1 piscina intensa y 2 leves. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 750 metros (30 piscinas) de manera moderada durante 7 minutos y velocidad alta 1 min. \n
Sabado: Realiza 700 metros (28 piscinas) de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#33', "natacion", "no", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 10 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 1500 metros (60 piscinas) de manera moderada. \n
Martes: Realiza 750 metros (30 piscinas) de manera intensa. \n
Miercoles: Realiza 1500 metros (60 piscinas)en intervalos, alternando entre 1 piscina intensa y 2 moderadas. \n
Jueves: Realiza 1200 metros (48 piscinas) de manera intensa durante 7 minutos y sprintea por 45 seg. \n
Viernes: Realiza 1500 metros (60 piscinas) de manera moderada. \n
Sabado: Descansa completamente. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#34', "natacion", "cardeopata", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 250 metros (10 piscinas) de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 200 metros (8 piscinas) con patas de rana. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 250 metros (10 piscinas) de manera leve durante 4 minutos y velocidad moderada durante 15 seg. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#35', "natacion", "cardeopata", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 500 metros (20 piscinas) de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 400 metros (16 piscinas) con manoplas y pull boy. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 400 metros (16 piscinas) de manera leve durante 5 minutos y moderada 1 min. \n
Sabado: Realiza 500 metros (20 piscinas) con tabla. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#36', "natacion", "cardeopata", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 800 metros (32 piscinas) de manera moderada. \n
Martes: Realiza 350 metros (14 piscinas) de manera intensa. \n
Miercoles: Realiza 1000 metros (40 piscinas) alternado manoplas y tabla. \n
Jueves: Realiza 350 metros (14 piscinas) moderada durante 3 minutos y velocidad alta 25 seg \n
Viernes: Realiza 800 metros (32 piscinas) de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#37', "natacion", "articulaciones", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza 350 metros (14 piscinas) de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 400 metros (16 piscinas) con tabla. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 450 metros (18 piscinas) de manera leve. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#38', "natacion", "articulaciones", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza 500 metros (20 piscinas) de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 350 metros (14 piscinas) con manoplas y pull boy. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 350 metros (14 piscinas) de manera moderada durante 7 minutos y velocidad intensa 25 seg. \n
Sabado: Realiza 500 metros (20 piscinas) de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#49', "natacion", "articulaciones", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza 700 metros (28 piscinas) alternando manoplas y tabla. \n
Martes: Realiza 250 metros (10 piscinas) de manera intensa. \n
Miercoles: Realiza 500 metros (20 piscinas) con manoplas y pull boy. \n
Jueves: Realiza 600 metros (24 piscinas) de manera moderada durante 3 minutos y sprintea 25 seg. \n
Viernes: Realiza 700 metros (28 piscinas) de manera moderada. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#40', "natacion", "columna", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza 250 metros (10 piscinas) de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 300 metros (12 piscinas) con tabla y patas de rana. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 400 metros (16 piscinas) de manera moderada durante 3 minutos y sprintea 15 seg. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#41', "natacion", "columna", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza 650 metros (26 piscinas) de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 350 metros (14 piscinas) con manoplas y pull boy. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 350 metros (14 piscinas) con tabla. \n
Sabado: Realiza 500 metros (20 piscinas) con patas de rana. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#42', "natacion", "columna", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso, sin recargar la zona afecrada. \n
Lunes: Realiza 800 metros (32 piscinas) alternando manoplas y tabla. \n
Martes: Realiza 300 metros (12 piscinas) de manera intensa. \n
Miercoles: Realiza 500 metros (20 piscinas) con pull boy. \n
Jueves: Realiza 600 metros (24 piscinas) de manera moderada durante 3 minutos y sprintea 30 seg. \n
Viernes: Realiza 500 metros (20 piscinas) con tabla y patas de rana. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#43', "natacion", "asmatico", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 200 metros (8 piscinas) de manera leve. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 200 metros (8 piscinas) con patas de rana. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 200 metros (10 piscinas) con manoplas. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#44', "natacion", "asmatico", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 400 metros (16 piscinas) de manera moderada. \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga. \n
Miercoles: Realiza 500 metros (20 piscinas) con manoplas y pull boy. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga. \n
Viernes: Realiza 350 metros (14 piscinas) de manera moderada durante 4 minutos y velocidad intensa 25 seg. \n
Sabado: Realiza 400 metros (16 piscinas) de manera moderada. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#45', "natacion", "asmatico", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza 800 metros (32 piscinas) de manera moderada. \n
Martes: Realiza 350 metros (14 piscinas) de manera intensa. \n
Miercoles: Realiza 1000 metros (40 piscinas) alternado manoplas y pull boy. \n
Jueves: Realiza 1000 metros (40 piscinas) con tabla y patas de rana \n
Viernes: Realiza 800 metros (32 piscinas) moderada durante 3 minutos y velocidad alta 25 seg. \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#46', "pesas", "no", 'principiante', 3,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza extensiones, sentadilla sumo, aductores, prensa, sentadilla hack y pantorilla (Todo esto con tu propio peso o pesos que no pasen los 2,5 kg). \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga o cardio, opcionalmente. \n
Miercoles: Realiza press plano y press inclinado solo con la barra, press militar y elevaciones laterales con mancuernas de 2,5 kg, fondos con tu propio peso y tricep en polea con 2,5 kg. \n
Jueves: Descansa, pero realiza estiramientos para evitar fatiga o cardio, opcionalmente. \n
Viernes: Realiza jalon unilateral, remo, nominadas, lumbares y biceps con mancuernas y maquina (Todo esto con tu propio peso o pesos que no pasenn los 2,5 kg). \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').

rutina('#47', "pesas", "no", 'intermedio', 4,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza extensiones, sentadilla sumo, aductores, prensa, sentadilla hack y pantorilla (Todo esto con pesos entre 10 kg y 15 kg). \n
Martes: Descansa, pero realiza estiramientos para evitar fatiga o cardio, opcionalmente. \n
Miercoles: Realiza press plano y press inclinado con la barra y 7,5 kg a cada lado, press militar y elevaciones laterales con mancuernas de 5 kg, triceps en maquina y polea con 5 kg. \n
Jueves: Realiza 2 puentes con 5 kg, peso muerto con mancuernas de 5 kg, elevacion en banco con 10 kg y ... \n
Viernes: Realiza jalon unilateral, remo, nominadas, lumbares y biceps con mancuernas y maquina (Todo esto con pesos no superiores a los 10 kg). \n
Sabado: Descansa, pero realiza estiramientos para evitar fatiga o cardio, opcionalmente. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes
').

rutina('#48', "pesas", "no", 'avanzado', 5,'
Empieza tu rutina realizando un estiramiento de al menos 15 minutos y calienta con ejercicios que involucren tu propio peso. \n
Lunes: Realiza extensiones, sentadilla sumo, aductores, prensa, sentadilla hack y pantorilla (Todo esto con pesos entre 20 kg y 30 kg). \n
Martes:  Realiza press plano y press inclinado con la barra y 12 kg a cada lado, press militar y elevaciones laterales con mancuernas de 10 kg, triceps en maquina y polea con 12 kg. \n
Miercoles: Realiza jalon unilateral, remo, nominadas, lumbares y biceps con mancuernas y maquina (Todo esto con pesos no superiores a los 15 kg). \n
Jueves: Realiza 2 puentes con 10 kg, peso muerto con mancuernas de 10 kg, elevacion en banco con 12 kg y ... \n
Viernes: Realiza una calse funcional donde se trabaja el cuerpo completo. \n
Sabado: Descansa completamente. \n
Domingo: Descansa completamente. \n
No olvides hidratarte constantemente y mantener un ritmo que soportes.
').




