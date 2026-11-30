# Validación
**[Pagina principal](../README.md)**

## 1. Coherencia entre análisis, UML y persistencia
* **Actores y roles:** Los actores del análisis (`Estudiante`, `Personal de atención`, `Coordinador`, `Administrador` y `Servicio externo de notificaciones`) se reflejan en el diagrama de casos de uso, en los escenarios de interacción y en la estructura de usuarios/roles/permisos del modelo lógico y SQL.
* **Ciclo de vida de la solicitud:** Los estados de la máquina de estados y de la tabla `solicitud` (`REGISTRADA`, `ASIGNADA`, `PENDIENTE_CITA`, `EN_ATENCION`, `CERRADA`, `REABIERTA`) coinciden y se respaldan con el historial en `historial_solicitud`.
* **Citas, historial y notificaciones:** Los escenarios de programación/modificación/cancelación de citas y de cierre de solicitudes corresponden con las tablas `cita`, `historial_solicitud` y `notificacion`, así como con las reglas de negocio (`RN-01` a `RN-07`).
* **Relaciones y cardinalidades:** Las entidades, claves primarias/foráneas y tablas intermedias (`rol_permiso`) guardan correspondencia con el modelo de clases y la normalización en SQL Server.

## 2. Hallazgos y correcciones aplicadas
* **Nomenclatura y formato en diagramas:** Revisión de etiquetas y líneas en los diagramas UML de StarUML v5 para evitar caracteres residuales o cruces que dificulten la lectura.
* **Reglas de integridad en base de datos:** Verificación de restricciones `CHECK`, `UNIQUE`, claves foráneas e índices en `solicitud`, `cita`, `historial_solicitud` y `notificacion`.

## 3. Verificación final antes de la entrega
* Repositorio público accesible en ventana privada sin iniciar sesión, con `README.md`, `proyecto.mdj`, exportaciones de diagramas, persistencia, Scrum y validación en su lugar.
* Entrega completada antes de la fecha límite del 30 de noviembre de 2026 a las 23:59 (hora de El Salvador), sin prórroga.
