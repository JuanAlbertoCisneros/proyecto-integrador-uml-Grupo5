# Decisiones de calidad y diseño

## 1. Trazabilidad del historial (Auditabilidad y mantenibilidad)
- **Problema:** Se pierde el historial de acciones y cambios de cada solicitud.
- **Decisión:** Guardar cada evento (estado, asignación, cita, cierre o reapertura) en `historial_solicitud` vinculado a `solicitud` y `usuario`, sin borrar datos al cerrar o reabrir.
- **Impacto:** Seguimiento auditable y confiable del ciclo de vida de cada caso.

## 2. Coherencia de citas y sin solapamientos (Integridad y fiabilidad)
- **Problema:** Hay citas con rangos horarios inválidos o choques para un mismo responsable.
- **Decisión:** Validar `hora_fin > hora_inicio` con `CHECK`, crear un índice en `cita` por `(id_responsable, fecha_cita, hora_inicio, hora_fin)` y comprobar disponibilidad antes de confirmar o reprogramar.
- **Impacto:** Evita cruces de horarios y agiliza la búsqueda de disponibilidad.

## 3. Permisos y notificaciones desacopladas (Acoplamiento y seguridad)
- **Problema:** Validar permisos y enviar avisos externos en las vistas/operaciones acopla el sistema y abre riesgos de acceso indebido.
- **Decisión:** Gestionar accesos con `rol`, `permiso` y `rol_permiso`, y aislar el envío externo tras un adaptador registrado en `notificacion`.
- **Impacto:** Control de acceso por rol más seguro y cambios en notificaciones sin tocar solicitudes ni citas.
