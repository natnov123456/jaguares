-- Imágenes subidas desde el panel (galería y plantillas de certificados) guardadas en la base de datos.
-- El disco del servidor en el plan gratuito de la nube se borra en cada despliegue o reinicio: la copia de
-- esta tabla es la definitiva y el disco solo se usa como caché. Idempotente.

CREATE TABLE IF NOT EXISTS archivos_subidos (
  url        VARCHAR(300) PRIMARY KEY,   -- dirección pública, ej. /uploads/galeria/<álbum>/<archivo>.jpg
  contenido  BYTEA        NOT NULL,
  creado_en  TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

-- Permisos del usuario de la aplicación (si existe)
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'jaguares_app') THEN
    GRANT SELECT, INSERT, UPDATE, DELETE ON archivos_subidos TO jaguares_app;
  END IF;
END $$;
