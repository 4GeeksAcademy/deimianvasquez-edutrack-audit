-- ============================================================
-- EduTrack v2 — Consultas de auditoría (Q3)
-- ============================================================
-- Responde a las preguntas del responsable de operaciones
-- sobre el esquema normalizado.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Estudiantes inscritos en más de un curso
-- ------------------------------------------------------------
-- Queremos sus nombres y cuántos cursos están cursando.
-- ------------------------------------------------------------
SELECT s.name, COUNT(e.id) AS courses_enrolled
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.name
HAVING COUNT(e.id) > 1;

-- ------------------------------------------------------------
-- 2. Cursos sin ninguna inscripción
-- ------------------------------------------------------------
-- Puede que los archivemos.
-- ------------------------------------------------------------
SELECT c.id, c.title, c.category
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
WHERE e.id IS NULL;

-- ------------------------------------------------------------
-- 3. Porcentaje de completado medio por instructor
-- ------------------------------------------------------------
SELECT c.instructor_name, ROUND(AVG(e.completion_percentage), 2) AS avg_completion_pct
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.instructor_name;

-- ------------------------------------------------------------
-- 4. Estudiantes que han aprobado al menos un curso
-- ------------------------------------------------------------
-- Muestra su nombre y el título del curso que aprobaron.
-- ------------------------------------------------------------
SELECT DISTINCT s.name, c.title AS passed_course
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE e.passed = TRUE;

-- ------------------------------------------------------------
-- 5. Integridad referencial — inscripciones huérfanas
-- ------------------------------------------------------------
-- ¿Hay inscripciones vinculadas a un estudiante o curso
-- que ya no existe en la base de datos?
-- ------------------------------------------------------------
SELECT e.id AS enrollment_id, e.student_id, e.course_id
FROM enrollments e
LEFT JOIN students s ON e.student_id = s.id
LEFT JOIN courses c ON e.course_id = c.id
WHERE s.id IS NULL OR c.id IS NULL;

-- ------------------------------------------------------------
-- 6. Categoría que genera más ingresos
-- ------------------------------------------------------------
-- Teniendo en cuenta el precio actual del curso (monthly_fee
-- de la tabla courses, no necesariamente el monthly_fee_paid
-- de la inscripción).
-- ------------------------------------------------------------
SELECT c.category, SUM(c.monthly_fee) AS total_revenue
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.category
ORDER BY total_revenue DESC;