# Sistema de Gestión de Ventas

**Autor:** Carlos Moreno  
**Curso:** SQL: de las bases a las mejores prácticas

## Propósito

Base de datos relacional para registrar clientes, productos y ventas, y generar reportes comerciales. El modelo permite consultar qué se vendió, a quién, en qué cantidad y por qué importe.

## Modelo de datos

- **clientes**: datos de clientes y correo electrónico único.
- **productos**: catálogo con precio positivo y stock no negativo.
- **ventas**: registros de compras con cantidad positiva; cada venta referencia un cliente y un producto mediante claves foráneas.

Todas las tablas tienen clave primaria. Las claves foráneas de `ventas` aseguran la integridad referencial.

## Archivos

1. `schema.sql`: crea las tres tablas y sus restricciones (DDL).
2. `data.sql`: inserta cinco clientes, cinco productos y cinco ventas (DML).
3. `queries.sql`: contiene cinco consultas comentadas de solo lectura (DQL).

## Requisitos

PostgreSQL 17 o posterior y acceso mediante **psql** o **pgAdmin 4**. El proyecto se desarrolló en PostgreSQL 19 y utiliza sintaxis compatible con PostgreSQL 17.

## Ejecución desde cero

Cree una base de datos vacía llamada `gestion_ventas` y ejecute **en este orden**:

```bash
createdb -U postgres gestion_ventas
psql -U postgres -d gestion_ventas -v ON_ERROR_STOP=1 -f schema.sql
psql -U postgres -d gestion_ventas -v ON_ERROR_STOP=1 -f data.sql
psql -U postgres -d gestion_ventas -v ON_ERROR_STOP=1 -f queries.sql
```

Si la base ya existe, omita `createdb`. Para repetir la instalación, use otra base vacía; no ejecute `schema.sql` dos veces sobre las mismas tablas.

**En pgAdmin 4:** cree una base vacía, abra Query Tool sobre esa base y ejecute el contenido de `schema.sql`, luego `data.sql` y finalmente `queries.sql`.

## Preguntas de negocio

1. ¿Qué cliente compró cada producto y cuál fue el importe de cada venta? (`INNER JOIN`)
2. ¿Qué productos no registran ventas? (`LEFT JOIN`; con los datos iniciales no hay ninguno)
3. ¿Cuántas unidades y qué ingresos generó cada producto? (`GROUP BY`, `SUM`)
4. ¿Cuántas compras hizo cada cliente y cuánto gastó? (`WITH`/CTE)
5. ¿Cuáles son los tres productos con mayores ingresos? (`ORDER BY`, `LIMIT`)

## Validación esperada

Después de cargar los datos, debe haber cinco registros por tabla. Las cinco consultas fueron ejecutadas en pgAdmin 4 sobre PostgreSQL 19; la ejecución integral en PostgreSQL 17 queda pendiente de comprobación en ese entorno.

Los importes corresponden a los precios del catálogo multiplicados por las cantidades de cada venta. Son datos de demostración, no transacciones reales.
