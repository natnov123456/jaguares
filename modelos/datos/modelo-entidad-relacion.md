# Modelo entidad-relación

Esquema relacional en tercera forma normal, implementado en los scripts DDL de [db/](../../db/)
(de `01_schema.sql` a `21_verificacion_donaciones.sql`). Las claves primarias son `UUID`, las foráneas
usan `ON DELETE CASCADE` o `SET NULL`, hay índices únicos para evitar duplicados (por ejemplo, una sola
inscripción por participante y curso) y las operaciones críticas (inscripción, lista de espera, registro
de donación con su bitácora) van dentro de una transacción.

![Modelo entidad-relación](../imagenes/modelo-entidad-relacion.png)

Para que el diagrama se lea mejor no incluimos las tablas de soporte (`registro_actividad`,
`consentimientos`, `exportaciones`, `notificaciones_log`, `pagina_institucional`, `consultas_contacto`,
`noticias`); están en `db/`.
