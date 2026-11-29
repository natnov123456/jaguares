# UML: secuencia 3, exportación de un reporte (PDF / Excel)

Es la secuencia de "reporte" que pide el formulario. Corresponde a las historias FUJ-106 (JAG-20) y
FUJ-124 (JAG-71), al requisito RF-06 y a los casos de prueba CP-06 y CP-18.

Código: [ReportesController.Exportar](../../backend/src/FundacionJaguares.Api/Controllers/ReportesController.cs),
[ReporteService.ExportarAsync](../../backend/src/FundacionJaguares.Application/Reportes/ReporteService.cs) y
los proveedores `IProveedorReportes` (`ReportesFinanzas`, `ReportesActividades`, etc.).

![UML: secuencia 3, exportación de un reporte](../imagenes/secuencia-03-reporte.png)

Reglas de negocio que se ven en el diagrama:
- Se valida el rol del usuario antes de consultar los datos.
- Cada exportación, salga bien o falle, queda registrada para auditoría.
- Si no hay datos no se genera un archivo vacío (criterio de aceptación de FUJ-124).
