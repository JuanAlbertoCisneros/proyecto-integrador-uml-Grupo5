# Informe de Validación y Decisiones de Calidad

[Página principal](../README.md)

## 1. Coherencia entre análisis, UML y persistencia
* **Actores y roles:** Los actores del análisis (`Estudiante`, `Personal de atención`, `Coordinador`, `Administrador` y `Servicio externo de notificaciones`) se reflejan en el diagrama de casos de uso, en los escenarios de interacción y en la estructura de usuarios/roles/permisos del modelo lógico y SQL.
* **Ciclo de vida de la solicitud:** Los estados de la máquina de estados y de la tabla `solicitud` (`Registrada`, `Asignada`, `PendienteCita`, `EnAtencion`, `Cerrada`, `Reabierta`) coinciden y se respaldan con el historial en `historial_solicitud`.
* **Citas, historial y notificaciones:** Los escenarios de programación/modificación/cancelación de citas y de cierre de solicitudes corresponden con las tablas `cita`, `historial_solicitud` y `notificacion`, así como con las reglas de negocio (`RN-01` a `RN-07`).
* **Relaciones y cardinalidades:** Las entidades, claves primarias/foráneas y tablas intermedias (`rol_permiso`, `usuario_rol`) guardan correspondencia con el modelo de clases y la normalización hasta 3FN en SQL Server.

## 2. Matriz de validación cruzada de artefactos

| Aspecto validado | Artefacto origen | Artefacto destino | Resultado de validación |
| :--- | :--- | :--- | :--- |
| Identificación única de estudiantes (`RN-01`) | `requisitos.md` (`RF-01`) | `Estudiante` (Clases) y `estudiante.codigo_unico` (`UNIQUE`) | **Aprobado:** Restricción única aplicada. |
| Prevención de cruce de citas (`RN-04`) | `reglas-y-criterios.md` (`CA-02`) | `03-secuencia.png` (`validarConflicto`) e índice en `cita` | **Aprobado:** Validado en flujo y datos. |
| Auditoría e historial inmutable (`RN-05`, `RN-06`) | `05-estados-solicitud.png` | `04-comunicacion.png` y tabla `historial_solicitud` | **Aprobado:** Todo cambio registra evento. |
| Desacoplamiento de avisos (`RF-10`) | `01-casos-de-uso.png` (`<<extend>>`) | `08-componentes.png` (`AdaptadorNotificaciones`) y `notificacion` | **Aprobado:** Interfaz externa aislada. |

## 3. Decisiones de diseño relacionadas con calidad

### Decisión 1: Desacoplamiento mediante adaptador de notificaciones (Modularidad y Mantenibilidad)
* **Problema:** El envío de avisos ante cambios de estado o citas depende de un servicio externo institucional (correo/portal), lo que podría acoplar el núcleo del sistema a un proveedor tecnológico específico.
* **Decisión adoptada:** Aislar la comunicación externa en un paquete `Integracion` y un componente dedicado (`AdaptadorNotificaciones`), persistiendo previamente cada evento en la tabla `notificacion` con su estado de envío (`Pendiente`, `Enviada`, `Fallida`).
* **Impacto esperado:** Permite cambiar el proveedor de mensajería o reintentar envíos fallidos sin modificar la lógica central de atención de solicitudes ni perder trazabilidad.

### Decisión 2: Control de acceso granular basado en roles y permisos RBAC (Seguridad)
* **Problema:** Operaciones críticas como reabrir una solicitud cerrada (`RN-06`), asignar casos o consultar reportes globales no deben ejecutarse por usuarios sin autorización.
* **Decisión adoptada:** Centralizar la autorización en el paquete `Seguridad` (`ModuloSeguridadAccesos`), modelando la relación muchos a muchos entre `Rol` y `Permiso` (`rol_permiso`) y verificando permisos antes de ejecutar transiciones de estado.
* **Impacto esperado:** Garantiza el cumplimiento de `RNF-02` (100% de operaciones críticas verificadas) y evita modificaciones no autorizadas sobre solicitudes cerradas o agendas de terceros.

### Decisión 3: Indexación compuesta y bitácora desacoplada por evento (Rendimiento y Escalabilidad)
* **Problema:** Consultar disponibilidad horaria de responsables para evitar solapamientos (`RN-04`) y reconstruir el historial completo de cada caso puede degradar el rendimiento conforme crece el volumen de solicitudes semestrales.
* **Decisión adoptada:** Implementar una tabla histórica independiente (`historial_solicitud`) vinculada por clave foránea e índices compuestos sobre `(id_personal, fecha_hora_inicio, fecha_hora_fin)` en `cita` y `(id_solicitud, fecha_evento)` en `historial_solicitud`.
* **Impacto esperado:** Mantiene los tiempos de consulta por debajo de los 3 segundos (`RNF-03`) y facilita la generación de reportes de carga laboral y tiempos de atención (`RF-11`).

## 4. Hallazgos y correcciones aplicadas
* **Nomenclatura y formato en diagramas:** Revisión de etiquetas y líneas en los diagramas UML de StarUML v5 para asegurar coherencia entre casos de uso, mensajes de secuencia/comunicación y operaciones de clases.
* **Reglas de integridad en base de datos:** Verificación de restricciones `CHECK`, `UNIQUE`, claves foráneas e índices en `solicitud`, `cita`, `historial_solicitud` y `notificacion`.
* **Completitud documental en GitHub:** Estandarización de enlaces internos, roles laborales en `README.md`, registro de seguimiento/retrospectiva Scrum y estructura de carpetas para video y presentación.

## 5. Verificación final antes de la entrega
* Repositorio público accesible en ventana privada sin iniciar sesión, con `README.md`, `proyecto.mdj`, exportaciones de diagramas, persistencia, Scrum y validación en su lugar.
* Entrega completada antes de la fecha límite del 30 de noviembre de 2026 a las 23:59 (hora de El Salvador), sin prórroga.
