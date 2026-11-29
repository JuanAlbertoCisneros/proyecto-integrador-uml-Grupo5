# Requisitos funcionales y no funcionales
**[Pagina principal](../README.md)**
## 1. Requisitos funcionales
* **RF-01 — Registro y consulta de estudiantes:** Permitir registrar estudiantes con identificación única y consultar sus datos básicos.
* **RF-02 — Registro de solicitudes:** Permitir registrar una solicitud vinculada a un estudiante, fecha de registro, categoría y estado inicial.
* **RF-03 — Categorización de solicitudes:** Clasificar cada solicitud según categorías definidas y permitir su actualización bajo permisos adecuados.
* **RF-04 — Asignación de responsables:** Asignar o reasignar solicitudes a personal de atención autorizado y apoyar la distribución de carga.
* **RF-05 — Programación de citas:** Agendar citas asociadas a una solicitud y a un responsable, validando disponibilidad horaria.
* **RF-06 — Modificación y cancelación de citas:** Reprogramar o cancelar citas existentes, registrando el motivo y disparando avisos correspondientes.
* **RF-07 — Consulta de estado e historial:** Consultar el estado actual de una solicitud y el registro cronológico de cambios y acciones realizadas.
* **RF-08 — Resultados, observaciones y cierre:** Registrar observaciones y resultados, pasar la solicitud a estado cerrado y controlar la reapertura autorizada.
* **RF-09 — Gestión de usuarios, roles y permisos:** Administrar usuarios, roles y permisos para restringir o habilitar operaciones según el perfil.
* **RF-10 — Notificaciones de cambios relevantes:** Enviar avisos mediante el servicio externo de notificaciones ante eventos clave (asignación, citas, cambios de estado o cierre).
* **RF-11 — Generación de reportes:** Emitir reportes de solicitudes, tiempos de atención y carga de trabajo.

## 2. Requisitos no funcionales
* **RNF-01 — Disponibilidad:** Disponibilidad operativa objetivo del 99 % durante el horario de atención institucional.
* **RNF-02 — Seguridad:** Verificación obligatoria de autenticación y permisos de rol en el 100 % de las operaciones de gestión, cierre o reapertura.
* **RNF-03 — Rendimiento:** Tiempo de respuesta menor o igual a 3 segundos en consultas de solicitudes, citas y reportes estándar bajo carga normal.
* **RNF-04 — Trazabilidad e integridad:** Conservación íntegra del historial de cambios y citas sin sobrescritura destructiva de eventos anteriores.
* **RNF-05 — Usabilidad:** Registro de solicitudes o programación de citas completables en un máximo de 4 pasos principales.
* **RNF-06 — Mantenibilidad y escalabilidad:** Diseño modular y modelo lógico estructurado para incorporar nuevas categorías o reportes sin alterar la autenticación base ni comprometer la integridad referencial.
