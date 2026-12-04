namespace FundacionJaguares.Domain.Entities;

// Imagen subida desde el panel. La copia de la base es la definitiva; el disco del servidor es solo una caché.
public class ArchivoGuardado
{
    public string Url { get; set; } = "";
    public byte[] Contenido { get; set; } = [];
    public DateTime CreadoEn { get; set; } = DateTime.UtcNow;
}
