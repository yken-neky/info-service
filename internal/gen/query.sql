-- query.sql
-- Consultas para la tabla todus.info, diseñadas para sqlc (MySQL).

-- name: CreateInfo :execresult
-- Inserta un nuevo registro de información.
-- Parámetros:
--   - latest_version_code: string (ej. "3")
--   - latest_version_name: string (ej. "1.2.0")
--   - update_message: string (puede ser NULL si no hay mensaje)
--   - is_update_mandatory: bool (1/0)
--   - global_message: []byte (JSON, puede ser NULL)
--   - expiration_date: string (formato "YYYY-MM-DD")
--   - is_expired: bool (1/0)
INSERT INTO info (
    latest_version_code,
    latest_version_name,
    update_message,
    is_update_mandatory,
    global_message,
    expiration_date,
    is_expired
) VALUES (
             ?, ?, ?, ?, ?, ?, ?
         );

-- name: GetInfoByID :one
-- Obtiene un registro por su ID.
SELECT * FROM info
WHERE id = ? LIMIT 1;

-- name: GetCurrentInfo :one
-- Devuelve el registro más reciente no expirado (el que debe servir a la app).
-- Se ordena por fecha de expiración descendente y, en caso de empate, por ID.
SELECT * FROM info
WHERE is_expired = 0 AND expiration_date >= CURDATE()
ORDER BY expiration_date DESC, id DESC
    LIMIT 1;

-- name: ListAllInfo :many
-- Lista todos los registros, ordenados del más reciente al más antiguo.
SELECT * FROM info
ORDER BY expiration_date DESC, id DESC;

-- name: ListInfoByVersionCode :many
-- Busca registros que coincidan exactamente con un código de versión.
SELECT * FROM info
WHERE latest_version_code = ?
ORDER BY expiration_date DESC;

-- name: ListInfoByVersionName :many
-- Busca registros cuyo nombre de versión contenga una subcadena (usar con %).
SELECT * FROM info
WHERE latest_version_name LIKE ?
ORDER BY expiration_date DESC;

-- name: ListActiveUpdateMessages :many
-- Obtiene registros con mensaje de actualización activo (no expirados).
SELECT * FROM info
WHERE update_message IS NOT NULL
  AND is_expired = 0
  AND expiration_date >= CURDATE()
ORDER BY expiration_date DESC;

-- name: ListMandatoryUpdates :many
-- Obtiene registros con actualización obligatoria activa.
SELECT * FROM info
WHERE is_update_mandatory = 1
  AND is_expired = 0
  AND expiration_date >= CURDATE()
ORDER BY expiration_date DESC;

-- name: ListNonExpiredInfo :many
-- Lista todos los registros no expirados.
SELECT * FROM info
WHERE is_expired = 0 AND expiration_date >= CURDATE()
ORDER BY expiration_date DESC;

-- name: UpdateInfo :exec
-- Actualiza un registro existente (todos los campos excepto ID).
UPDATE info
SET
    latest_version_code = ?,
    latest_version_name = ?,
    update_message = ?,
    is_update_mandatory = ?,
    global_message = ?,
    expiration_date = ?,
    is_expired = ?
WHERE id = ?;

-- name: UpdateInfoExpiredStatus :exec
-- Marca un registro como expirado (is_expired = 1).
UPDATE info
SET is_expired = 1
WHERE id = ?;

-- name: DeleteInfo :exec
-- Elimina un registro permanentemente por su ID.
DELETE FROM info
WHERE id = ?;

-- name: ExpireOldRecords :exec
-- Actualiza is_expired = 1 para todos los registros con fecha de expiración anterior a hoy.
-- Útil para tareas programadas (cron).
UPDATE info
SET is_expired = 1
WHERE expiration_date < CURDATE() AND is_expired = 0;