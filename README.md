# MrTrainer

Sistema experto conversacional en Prolog que recomienda rutinas de ejercicio. Tarea del curso Paradigmas de Programación, Instituto Tecnológico de Costa Rica.

> Respaldo sin historial de commits del repositorio del equipo (privado).

## Cómo funciona

- Lee frases en español desde la consola de SWI-Prolog y las pasa a minúsculas y a una lista de palabras.
- Reglas gramaticales reconocen el saludo y las respuestas.
- Pregunta por deporte, nivel, días disponibles y padecimientos o patologías.
- Con eso arma la rutina (`obtenerRutina/6`).

## Cómo ejecutarlo

```
swipl MrTrainer.pl
?- iniciar.
```

## Equipo

Randall Bryan Bolaños López (Randall-BL) y Yonathanms.
