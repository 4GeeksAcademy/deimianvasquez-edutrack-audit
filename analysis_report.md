# EduTrack v2 — Informe de auditoría (Q3)

## Resumen ejecutivo

Se analizó la base de datos normalizada de EduTrack (versión 2) con **8 estudiantes**,
**7 cursos** y **16 inscripciones**. A continuación se presentan los hallazgos para cada
una de las 10 consultas realizadas.

---

## INNER JOIN

### 1. Todas las inscripciones con datos del estudiante y curso

| Estudiante      | Curso                       | Completado |
|-----------------|-----------------------------|-----------:|
| Emily Watson    | Intro to Python             | 85%        |
| Emily Watson    | Web Design Basics           | 60%        |
| Klaus Weber     | Intro to Python             | 92%        |
| Klaus Weber     | Data Analysis with SQL      | 78%        |
| Lucia Fernandes | Web Design Basics           | 5%         |
| Lucia Fernandes | Digital Marketing 101       | 3%         |
| Marco Rossi     | Advanced Python             | 95%        |
| Marco Rossi     | Intro to Python             | 88%        |
| Yuki Nakamura   | Data Analysis with SQL      | 45%        |
| Yuki Nakamura   | UI/UX Fundamentals          | 0%         |
| Pierre Dubois   | UI/UX Fundamentals          | 0%         |
| Priya Sharma    | Digital Marketing 101       | 70%        |
| Priya Sharma    | Intro to Python             | 55%        |
| Pierre Dubois   | Data Analysis with SQL      | 20%        |
| Emily Watson    | Advanced Python             | 40%        |
| Lucia Fernandes | Advanced Python             | 0%         |

**Total:** 16 inscripciones listadas.

---

### 2. Estudiantes que han aprobado al menos un curso

| Estudiante      | Email                               | Curso aprobado               |
|-----------------|-------------------------------------|------------------------------|
| Emily Watson    | emily.watson@student.edutrack.com   | Intro to Python              |
| Klaus Weber     | klaus.weber@student.edutrack.com    | Intro to Python              |
| Klaus Weber     | klaus.weber@student.edutrack.com    | Data Analysis with SQL       |
| Marco Rossi     | marco.rossi@student.edutrack.com    | Advanced Python              |
| Marco Rossi     | marco.rossi@student.edutrack.com    | Intro to Python              |
| Priya Sharma    | priya.sharma@student.edutrack.com   | Digital Marketing 101        |

**4 estudiantes** han aprobado al menos un curso.

---

### 3. Porcentaje de completado medio por instructor (ordenado)

| Instructor        | Completado medio |
|-------------------|-----------------:|
| Marta López       | 66.14%           |
| Carlos Vega       | 40.00%           |
| Lucia Prades      | 36.50%           |
| Pending assignment| 0.00%            |

---

## LEFT JOIN (datos faltantes)

### 4. Estudiantes sin ninguna inscripción

| ID | Nombre         | Email                               |
|----|----------------|-------------------------------------|
| 8  | Giulia Romano  | giulia.romano@student.edutrack.com  |

Solo **Giulia Romano** se registró pero nunca se inscribió en ningún curso.

---

### 5. Cursos sin ninguna inscripción

| ID | Título          | Categoría  | Instructor         |
|----|-----------------|------------|--------------------|
| 7  | Email Campaigns | Marketing  | Lucia Prades       |

Solo **Email Campaigns** (id=7) no tiene inscripciones.

---

## Agregación entre tablas

### 6. Estudiantes inscritos en más de un curso

| Estudiante       | Cursos inscritos |
|------------------|-----------------:|
| Emily Watson     | 3               |
| Klaus Weber      | 2               |
| Lucia Fernandes  | 3               |
| Marco Rossi      | 2               |
| Yuki Nakamura    | 2               |
| Pierre Dubois    | 2               |
| Priya Sharma     | 2               |

**7 estudiantes** cursan más de un curso.

---

### 7. Ingresos totales por categoría

| Categoría    | Ingreso total |
|--------------|--------------:|
| Programming  | $409.93       |
| Data         | $179.97       |
| Design       | $169.96       |
| Marketing    | $59.98        |

**Cálculos (precio del curso × número de inscripciones):**
- **Programming:** Intro to Python ($49.99 × 4) + Advanced Python ($69.99 × 3) = **$409.93**
- **Data:** Data Analysis with SQL ($59.99 × 3) = **$179.97**
- **Design:** Web Design Basics ($39.99 × 2) + UI/UX Fundamentals ($44.99 × 2) = **$169.96**
- **Marketing:** Digital Marketing 101 ($29.99 × 2) + Email Campaigns ($19.99 × 0) = **$59.98**

---

### 8. Número de estudiantes inscritos por instructor

| Instructor        | Estudiantes inscritos |
|-------------------|---------------------:|
| Marta López       | 4                   |
| Carlos Vega       | 4                   |
| Lucia Prades      | 2                   |
| Pending assignment| 2                   |

**Nota:** Estudiantes únicos contados por instructor. Por ejemplo, Emily Watson
está inscrita en Intro to Python (Marta López) y Advanced Python (Carlos Vega),
por lo que cuenta para ambos instructores.

---

## Integridad de datos

### 9. Inscripciones con student_id huérfano

**Resultado: Sin incidencias.** No hay inscripciones cuyo `student_id`
no corresponda a un estudiante existente.

---

### 10. Inscripciones con course_id huérfano

**Resultado: Sin incidencias.** No hay inscripciones cuyo `course_id`
no corresponda a un curso existente.

---

## Recomendaciones

1. **Asignar instructor** para UI/UX Fundamentals (actualmente "Pending assignment").
2. **Evaluar archivo o promoción** de Email Campaigns — cero inscripciones.
3. **Fortalecer categoría Marketing** que genera solo $59.98.
4. **Monitorear estudiantes con bajo progreso:** Lucia Fernandes (5%, 3%, 0%) y Yuki Nakamura (45%, 0%).