# LAB | Normalización SQL, DDL y Agregación

Este repositorio contiene la solución del laboratorio de SQL sobre normalización, creación de tablas con DDL y consultas de agregación.

## Objetivos

El objetivo de este laboratorio es practicar:

- Normalización de bases de datos
- Primera Forma Normal, Segunda Forma Normal y Tercera Forma Normal
- Dependencias funcionales
- Creación de tablas con SQL DDL
- Claves primarias
- Claves foráneas
- Inserción de datos
- Consultas de agregación
- GROUP BY
- JOIN
- Restricciones CHECK, NOT NULL y UNIQUE
- Índices

## Ejercicio 1: Base de datos de Blog

El conjunto de datos original del blog tenía información repetida de autores.

Para normalizar los datos hasta 3FN, el esquema se dividió en:

- `authors`
- `articles`

### Relación

Un autor puede escribir muchos artículos.

### Archivo

```text
blog_database.sql