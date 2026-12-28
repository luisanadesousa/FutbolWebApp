-- Sprint 4 - Validacion: lista de nacionalidades (tablas CodeType y CodeMast)
-- Code (max. 10 caracteres) guarda un codigo corto y Description el nombre completo.
-- En jugador y entrenador se guarda el codigo; la lista desplegable muestra el nombre.

USE futbol;

START TRANSACTION;

-- 1. Tipo de lista
INSERT INTO codetype (Type, Description, Comment)
VALUES ('NACION', 'Nacionalidades', 'Nacionalidades de jugadores y entrenadores');

-- 2. Valores de la lista (solo las nacionalidades que existen ahora)
INSERT INTO codemast (Type, Code, Description) VALUES
  ('NACION', 'ALE', 'Alemán'),
  ('NACION', 'ARG', 'Argentino'),
  ('NACION', 'BEL', 'Belga'),
  ('NACION', 'BRA', 'Brasileño'),
  ('NACION', 'COL', 'Colombiano'),
  ('NACION', 'EGI', 'Egipcio'),
  ('NACION', 'ESC', 'Escocés'),
  ('NACION', 'ESL', 'Esloveno'),
  ('NACION', 'ESP', 'Español'),
  ('NACION', 'FRA', 'Francés'),
  ('NACION', 'HUN', 'Húngaro'),
  ('NACION', 'ING', 'Inglés'),
  ('NACION', 'ITA', 'Italiano'),
  ('NACION', 'MOZ', 'Mozambiqueño'),
  ('NACION', 'NED', 'Neerlandés'),
  ('NACION', 'NOR', 'Noruego'),
  ('NACION', 'POL', 'Polaco'),
  ('NACION', 'POR', 'Portugués'),
  ('NACION', 'URU', 'Uruguayo');

-- 3. Cambiar el nombre que ya tienen jugadores y entrenadores por su codigo
UPDATE jugador AS t
JOIN codemast AS c ON c.Type = 'NACION' AND c.Description = t.Nacionalidad
SET t.Nacionalidad = c.Code;

UPDATE entrenador AS t
JOIN codemast AS c ON c.Type = 'NACION' AND c.Description = t.Nacionalidad
SET t.Nacionalidad = c.Code;

COMMIT;

-- 4. Comprobacion: no deberia salir ninguna fila
SELECT 'jugador' AS tabla, ID, Nacionalidad FROM jugador
WHERE Nacionalidad IS NOT NULL AND Nacionalidad NOT IN (SELECT Code FROM codemast WHERE Type = 'NACION')
UNION ALL
SELECT 'entrenador', ID, Nacionalidad FROM entrenador
WHERE Nacionalidad IS NOT NULL AND Nacionalidad NOT IN (SELECT Code FROM codemast WHERE Type = 'NACION');
