-- V24: el grupo de ruta por subruta queda anclado.
-- No se puede eliminar definitivamente ni abandonar manualmente. Sí se puede
-- ocultar para el usuario (acción personal, no afecta al grupo).
ALTER TABLE conversacion
    ADD COLUMN IF NOT EXISTS es_protegido BOOLEAN NOT NULL DEFAULT FALSE;

-- Los grupos de ruta que ya existían pasan a ser anclados.
UPDATE conversacion
   SET es_protegido = TRUE
 WHERE tipo_conversacion = 'GRUPO_RUTA'
   AND es_protegido = FALSE;
