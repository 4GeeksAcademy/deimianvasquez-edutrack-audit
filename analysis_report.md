# EduTrack v2 — Informe de auditoría (Q3)

## Resumen ejecutivo

Se analizó la base de datos normalizada de EduTrack (versión 2) con 8 estudiantes,
7 cursos y 16 inscripciones. A continuación se presentan los hallazgos para cada
pregunta formulada por el responsable de operaciones.

---

## 1. Estudiantes inscritos en más de un curso

| Estudiante       | Cursos inscritos |
|------------------|-----------------:|
| Emily Watson     | 3               |
| Klaus Weber      | 2               |
| Lucia Fernandes  | 3               |
| Marco Rossi      | 2               |
| Yuki Nakamura    | 2               |
| Pierre Dubois    | 2               |
| Priya Sharma     | 2               |

**Total:** 7 estudiantes cursan más de un curso. Solo Giulia Romano (id=8) no
tiene ninguna inscripción.

---

## 2. Cursos sin ninguna inscripción

| ID | Título            | Categoría  |
|----|-------------------|------------|
| 7  | Email Campaigns   | Marketing  |

Solo el curso **Email Campaigns** (id=7) no tiene inscripciones. Sería candidato
para archivo.

---

## 3. Porcentaje de completado medio por instructor

| Instructor        | Completado medio |
|-------------------|-----------------:|
| Marta López       | 66.14%           |
| Carlos Vega       | 40.00%           |
| Lucia Prades      | 36.50%           |
| Pending assignment| 0.00%            |

**Cálculos:**
- **Marta López** (Intro to Python + Data Analysis with SQL): (85+92+88+55+78+45+20) ÷ 7 = **66.14%**
- **Carlos Vega** (Web Design Basics + Advanced Python): (60+5+95+40+0) ÷ 5 = **40.00%**
- **Lucia Prades** (Digital Marketing 101): (3+70) ÷ 2 = **36.50%**
- **Pending assignment** (UI/UX Fundamentals): (0+0) ÷ 2 = **0.00%**

---

## 4. Estudiantes que han aprobado al menos un curso

| Estudiante      | Curso aprobado               |
|-----------------|------------------------------|
| Emily Watson    | Intro to Python              |
| Klaus Weber     | Intro to Python              |
| Klaus Weber     | Data Analysis with SQL       |
| Marco Rossi     | Advanced Python              |
| Marco Rossi     | Intro to Python              |
| Priya Sharma    | Digital Marketing 101        |

**4 estudiantes** han aprobado al menos un curso. Klaus Weber y Marco Rossi
tienen 2 cursos aprobados cada uno.

---

## 5. Integridad referencial — inscripciones huérfanas

**Resultado: Sin incidencias.** No se encontraron inscripciones vinculadas
a un estudiante o curso que no exista en la base de datos. Todas las 16
inscripciones tienen referencias válidas a las tablas `students` y `courses`.

---

## 6. Categoría que genera más ingresos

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

**Conclusión:** La categoría **Programming** genera el mayor ingreso total.

---

## Recomendaciones

1. **Asignar instructor** para UI/UX Fundamentals (actualmente "Pending assignment").
2. **Evaluar archivo o promoción** de Email Campaigns — cero inscripciones.
3. **Fortalecer categoría Marketing** que genera solo $59.98.
4. **Monitorear estudiantes con bajo progreso:** Lucia Fernandes (5%, 3%, 0%) y Yuki Nakamura (45%, 0%).