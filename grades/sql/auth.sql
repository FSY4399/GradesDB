--
-- Autor: David Ruiz
-- Fecha: Noviembre de 2026
-- Descripción: credenciales de acceso de los usuarios de la aplicación (RNF01): la contraseña y el
-- rol, como columnas de people, la tabla de usuarios.
-- Ejecutar después de populate_db.sql.
-- Se incluye en: iissi1/labs/AN-B y L6 (en fragmentos)
--
USE academic;

ALTER TABLE people
  ADD COLUMN password VARCHAR(128),
  ADD COLUMN role     VARCHAR(10),
  ADD CONSTRAINT ck_people_rnf01_role CHECK (role IN ('admin', 'teacher', 'student'));

-- La contraseña de cada persona es la parte de su correo anterior a la @.
UPDATE people SET password = SUBSTRING_INDEX(email, '@', 1);
ALTER TABLE people MODIFY password VARCHAR(128) NOT NULL;

-- Alumnos
UPDATE people SET role = 'student'
  WHERE person_id IN (SELECT student_id FROM students);

-- Profesores
UPDATE people SET role = 'teacher'
  WHERE person_id IN (SELECT professor_id FROM professors);

-- Administrador. En los datos actuales no hay personal no docente: se usa la persona 1.
UPDATE people SET role = 'admin' WHERE person_id = 1;
