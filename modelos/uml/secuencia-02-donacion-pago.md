# UML: secuencia 2, donación en línea y verificación del Contador

Es la secuencia de "pago" que pide el formulario. Corresponde a las historias FUJ-109 (JAG-23),
FUJ-116 (JAG-35) y FUJ-125 (JAG-72), a los requisitos RF-05 y RF-09 y a los casos de prueba CP-05,
CP-09 y CP-19.

Código: [DonacionesController](../../backend/src/FundacionJaguares.Api/Controllers/DonacionesController.cs),
[DonacionService](../../backend/src/FundacionJaguares.Application/Services/DonacionService.cs) y
[AuditoriaService](../../backend/src/FundacionJaguares.Application/Services/AuditoriaService.cs).

![UML: secuencia 2, donación en línea y verificación](../imagenes/secuencia-02-donacion-pago.png)

Reglas de negocio que se ven en el diagrama:
- No hay pasarela de pago; el pago se da por bueno cuando el Contador lo verifica.
- Cada registro, verificación o rechazo queda guardado en la bitácora y no se puede modificar (FUJ-125).
- Solo las donaciones confirmadas cuentan en el reporte financiero y en transparencia.
