# UML: secuencia 1, inscripción a un curso con control de cupos

Es la secuencia de "venta/cotización" que pide el formulario: el participante obtiene un cupo en un
curso. Corresponde a la historia FUJ-101 (JAG-15), al requisito RF-01 y al caso de prueba CP-01.

Código: [CursosController.Inscribir](../../backend/src/FundacionJaguares.Api/Controllers/CursosController.cs),
[CursoService.InscribirAsync](../../backend/src/FundacionJaguares.Application/Services/CursoService.cs) y
[CursoRepository.ReservarCupoAsync](../../backend/src/FundacionJaguares.Infrastructure/Repositories/Repositories.cs).

![UML: secuencia 1, inscripción a un curso](../imagenes/secuencia-01-inscripcion.png)

Reglas de negocio que se ven en el diagrama:
- El `UPDATE ... WHERE cupo_disponible > 0` evita que se asignen más cupos de los que hay cuando varios usuarios se inscriben a la vez (RNF-01).
- La restricción `UNIQUE (curso_id, participante_id)` impide inscribirse dos veces.
- La notificación (RF-10, FUJ-110) se envía después del commit.
