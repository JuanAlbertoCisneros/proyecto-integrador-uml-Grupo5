# Reglas de negocio, criterios de aceptación, supuestos y restricciones
**[Pagina principal](../README.md)**
## 1. Reglas de negocio
* **RN-01:** Cada estudiante debe identificarse de manera única.
* **RN-02:** Toda solicitud se asocia a un estudiante, fecha de registro, categoría y estado.
* **RN-03:** Solo el personal autorizado puede gestionar las solicitudes que le correspondan.
* **RN-04:** El sistema debe prevenir citas incompatibles para un mismo responsable en el mismo horario.
* **RN-05:** Los cambios relevantes y acciones de atención deben conservarse en un historial.
* **RN-06:** Una solicitud cerrada conserva su información histórica; la reapertura debe estar autorizada.
* **RN-07:** Las funciones disponibles dependen del rol y permisos del usuario.

## 2. Criterios de aceptación
* **CA-01 (Registro de solicitud):** Dado un estudiante identificado con categoría y datos válidos, al enviar la solicitud se crea con fecha de registro y estado inicial, y queda disponible para consulta.
* **CA-02 (Prevención de conflicto de citas):** Dado un responsable con una cita ya asignada en un rango horario, si se intenta agendar otra cita en un horario superpuesto para ese mismo responsable, el sistema rechaza la programación e informa el conflicto.
* **CA-03 (Historial y cierre):** Al cerrar una solicitud con observaciones y resultado, su historial previo se mantiene intacto; si un usuario sin permiso intenta reabrirla, el sistema deniega la acción.
* **CA-04 (Control por rol):** Si un usuario intenta ejecutar una acción fuera de su rol o permisos, el sistema bloquea la operación y no altera el estado de la solicitud ni de las citas.

## 3. Supuestos y restricciones
* **Supuestos:** Existe un catálogo institucional inicial de categorías de atención y una interfaz definida para interactuar con el servicio externo de notificaciones.
* **Restricciones:** Los diagramas UML deben elaborarse en StarUML versión 5 (incluyendo archivo `.mdj` y exportaciones) y el repositorio público en GitHub debe estar listo antes de la fecha límite del 30 de noviembre de 2026 a las 23:59 (hora de El Salvador), sin prórroga.
