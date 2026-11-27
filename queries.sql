-- ============================================================
-- EduTrack v2 — Consultas de auditoría (Q3)
-- ============================================================
-- Responde a las preguntas del responsable de operaciones
-- sobre el esquema normalizado.
--
-- Cada consulta usa al menos un JOIN.
-- No se usan subconsultas.
-- ============================================================

-- ============================================================
-- INNER JOIN
-- ============================================================

-- ------------------------------------------------------------
-- 1. Todas las inscripciones con nombre del estudiante,
--    título del curso y porcentaje de completado
-- ------------------------------------------------------------
SELECT s.name AS student_name, c.title AS course_title, e.completion_percentage
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id;

-- ------------------------------------------------------------
-- 2. Estudiantes que han aprobado al menos un curso
--    (nombre, email y título del curso aprobado)
-- ------------------------------------------------------------
SELECT DISTINCT s.name, s.email, c.title AS passed_course
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE e.passed = TRUE;

-- ------------------------------------------------------------
-- 3. Porcentaje de completado medio por instructor
--    ordenado de mayor a menor
-- ------------------------------------------------------------
SELECT c.instructor_name, ROUND(AVG(e.completion_percentage), 2) AS avg_completion_pct
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.instructor_name
ORDER BY avg_completion_pct DESC;

-- ============================================================
-- LEFT JOIN (detección de datos faltantes)
-- ============================================================

-- ------------------------------------------------------------
-- 4. Estudiantes que NO tienen ninguna inscripción
-- ------------------------------------------------------------
SELECT s.id, s.name, s.email
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.id IS NULL;

-- ------------------------------------------------------------
-- 5. Cursos que NO tienen ninguna inscripción
-- ------------------------------------------------------------
SELECT c.id, c.title, c.category, c.instructor_name
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
WHERE e.id IS NULL;

-- ============================================================
-- Agregación entre tablas
-- ============================================================

-- ------------------------------------------------------------
-- 6. Estudiantes inscritos en más de un curso
--    (nombres y cuántos cursos cursan)
-- ------------------------------------------------------------
SELECT s.name, COUNT(e.id) AS courses_enrolled
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.name
HAVING COUNT(e.id) > 1;

-- ------------------------------------------------------------
-- 7. Ingresos totales por categoría
--    (usando monthly_fee de courses, no monthly_fee_paid)
-- ------------------------------------------------------------
SELECT c.category, SUM(c.monthly_fee) AS total_revenue
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.category
ORDER BY total_revenue DESC;

-- ------------------------------------------------------------
-- 8. Cada instructor con el número de estudiantes
--    inscritos en sus cursos
-- ------------------------------------------------------------
SELECT c.instructor_name, COUNT(DISTINCT e.student_id) AS enrolled_students
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.instructor_name;

-- ============================================================
-- Integridad de datos
-- ============================================================

-- ------------------------------------------------------------
-- 9. Inscripciones cuyo student_id no existe en students
--    (registros huérfanos)
-- ------------------------------------------------------------
SELECT e.id AS enrollment_id, e.student_id
FROM enrollments e
LEFT JOIN students s ON e.student_id = s.id
WHERE s.id IS NULL;

-- ------------------------------------------------------------
-- 10. Inscripciones cuyo course_id no existe en courses
--     (registros huérfanos)
-- ------------------------------------------------------------
SELECT e.id AS enrollment_id, e.course_id
FROM enrollments e
LEFT JOIN courses c ON e.course_id = c.id
WHERE c.id IS NULL;