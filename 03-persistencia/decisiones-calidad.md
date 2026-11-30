
# Decisiones de calidad y diseño

## 1. Integridad y trazabilidad del historial (Auditabilidad y Mantenibilidad)
* **Problema:** En el escenario actual se pierde el historial de atención y no se puede verificar con claridad qué cambios o acciones ocurrieron en cada solicitud.
* **Decisión:** Registrar cada cambio de estado, asignación, cita, cierre o reapertura en la tabla `historial_solicitud` vinculada a `solicitud` y `usuario`, conservando los datos históricos al cerrar o reabrir una solicitud.
* **Impacto esperado:** Garantiza un seguimiento auditable y confiable de cada caso sin perder información previa ante cierres o reaperturas autorizadas.

## 2. Prevención de solapamiento de citas y coherencia de datos (Integridad y Fiabilidad)
* **Problema:** Se producen conflictos al programar citas para un mismo responsable en horarios coincidentes o con rangos inválidos.
* **Decisión:** Exigir `hora_fin > hora_inicio` mediante restricción `CHECK`, indexar `(id_responsable, fecha_cita, hora_inicio, hora_fin)` en `cita` y validar disponibilidad del responsable antes de confirmar o reprogramar una cita.
* **Impacto esperado:** Elimina choques de horarios para el mismo responsable y acelera la consulta de disponibilidad.

## 3. Desacoplamiento de notificaciones externas y control de permisos (Acoplamiento y Seguridad)
* **Problema:** Mezclar el envío directo de avisos externos o la validación de permisos dentro de todas las vistas/operaciones aumenta el acoplamiento y expone acciones a usuarios no autorizados.
* **Decisión:** Separar la gestión de roles/permisos (`rol`, `permiso`, `rol_permiso`) y aislar el envío de avisos mediante un componente adaptador y el registro en `notificacion`.
* **Impacto esperado:** Refuerza el control de acceso según rol y permite cambiar o ajustar el servicio externo de notificaciones sin alterar el núcleo de solicitudes y citas.
