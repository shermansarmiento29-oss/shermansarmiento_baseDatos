
SELECT 
    e.nombres, e.apellidos,
    es.nombre_especialidad AS especialidad,
    COUNT(c.id_cita) AS total_citas_atendidas
FROM empleados e
INNER JOIN especialidades es
    ON e.id_especialidad = es.id_especialidad
LEFT JOIN citas c
    ON e.id_empleado = c.id_empleado
    AND c.estado = 'atendida'
GROUP BY
    e.id_empleado,
    e.nombres,
    e.apellidos,
    es.nombre_especialidad
ORDER BY total_citas_atendidas DESC;