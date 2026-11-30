# Diccionario de datos — Sistema Integral de Gestión de Atención Universitaria
**[Pagina principal](../README.md)**

| Tabla | Campo | Tipo de dato (SQL Server) | Nulo | Clave / Restricción | Descripción |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `ESTUDIANTE` | `id_estudiante` | `INT` | No | `PK`, `IDENTITY` | Identificador interno único del estudiante. |
| `ESTUDIANTE` | `codigo_unico` | `VARCHAR(30)` | No | `UK` | Código o carné único institucional del estudiante (`RN-01`). |
| `ESTUDIANTE` | `nombre_completo` | `VARCHAR(150)` | No | — | Nombre y apellidos del estudiante. |
| `ESTUDIANTE` | `correo_institucional` | `VARCHAR(150)` | No | — | Correo institucional de contacto. |
| `USUARIO` | `id_usuario` | `INT` | No | `PK`, `IDENTITY` | Identificador interno único de la cuenta de usuario. |
| `USUARIO` | `nombre_usuario` | `VARCHAR(80)` | No | `UK` | Nombre de acceso o inicio de sesión. |
| `USUARIO` | `activo` | `BIT` | No | `DEFAULT 1` | Indica si la cuenta de usuario está habilitada. |
| `ROL` | `id_rol` | `INT` | No | `PK`, `IDENTITY` | Identificador único del rol (`Estudiante`, `PersonalAtencion`, `Coordinador`, `Administrador`). |
| `ROL` | `nombre_rol` | `VARCHAR(50)` | No | `UK` | Nombre distintivo del rol. |
| `PERMISO` | `id_permiso` | `INT` | No | `PK`, `IDENTITY` | Identificador único del permiso del sistema. |
| `PERMISO` | `codigo_permiso` | `VARCHAR(60)` | No | `UK` | Clave técnica del permiso (ej. `CITA_PROGRAMAR`, `SOLICITUD_REABRIR`). |
| `CATEGORIA_SOLICITUD` | `id_categoria` | `INT` | No | `PK`, `IDENTITY` | Identificador único de la categoría de atención. |
| `CATEGORIA_SOLICITUD` | `nombre_categoria` | `VARCHAR(80)` | No | `UK` | Nombre de la categoría (ej. Trámites, Orientación, Becas). |
| `SOLICITUD` | `id_solicitud` | `INT` | No | `PK`, `IDENTITY` | Identificador único de la solicitud estudiantil. |
| `SOLICITUD` | `id_estudiante` | `INT` | No | `FK -> ESTUDIANTE` | Estudiante que registró la solicitud (`RN-02`). |
| `SOLICITUD` | `id_categoria` | `INT` | No | `FK -> CATEGORIA_SOLICITUD` | Categoría asignada a la solicitud (`RN-02`). |
| `SOLICITUD` | `id_personal_asignado` | `INT` | Sí | `FK -> PERSONAL_ATENCION` | Responsable asignado actualmente para atender el caso. |
| `SOLICITUD` | `fecha_registro` | `DATETIME2` | No | — | Fecha y hora en que se registró la solicitud (`RN-02`). |
| `SOLICITUD` | `estado_actual` | `VARCHAR(30)` | No | `CHECK` | Estado actual en el ciclo de vida (`Registrada`, `Asignada`, `PendienteCita`, `EnAtencion`, `Cerrada`, `Reabierta`). |
| `SOLICITUD` | `observaciones` | `VARCHAR(1000)` | Sí | — | Notas u observaciones registradas durante la atención. |
| `SOLICITUD` | `resultado` | `VARCHAR(1000)` | Sí | — | Dictamen o resolución final al cerrar la solicitud (`RF-08`). |
| `CITA` | `id_cita` | `INT` | No | `PK`, `IDENTITY` | Identificador único de la cita programada. |
| `CITA` | `id_solicitud` | `INT` | No | `FK -> SOLICITUD` | Solicitud a la que pertenece la cita (`RF-05`). |
| `CITA` | `id_personal` | `INT` | No | `FK -> PERSONAL_ATENCION` | Responsable asignado a la cita para validar disponibilidad (`RN-04`). |
| `CITA` | `fecha_hora_inicio` | `DATETIME2` | No | `CHECK` | Fecha y hora de inicio de la cita. |
| `CITA` | `fecha_hora_fin` | `DATETIME2` | No | `CHECK (> inicio)` | Fecha y hora de finalización de la cita. |
| `CITA` | `estado_cita` | `VARCHAR(25)` | No | `CHECK` | Estado de la cita (`Programada`, `Reprogramada`, `Cancelada`, `Atendida`). |
| `HISTORIAL_SOLICITUD` | `id_historial` | `INT` | No | `PK`, `IDENTITY` | Identificador único de cada registro de auditoría/historial. |
| `HISTORIAL_SOLICITUD` | `id_solicitud` | `INT` | No | `FK -> SOLICITUD` | Solicitud cuyo evento o cambio de estado se registra (`RN-05`). |
| `HISTORIAL_SOLICITUD` | `fecha_evento` | `DATETIME2` | No | — | Momento exacto en que ocurrió el evento o cambio. |
| `HISTORIAL_SOLICITUD` | `estado_anterior` | `VARCHAR(30)` | Sí | — | Estado de la solicitud previo al cambio (si aplica). |
| `HISTORIAL_SOLICITUD` | `estado_nuevo` | `VARCHAR(30)` | No | — | Estado resultante o vigente tras el evento. |
| `HISTORIAL_SOLICITUD` | `detalle` | `VARCHAR(1000)` | No | — | Descripción del cambio, asignación, cita, cierre o reapertura. |
| `NOTIFICACION` | `id_notificacion` | `INT` | No | `PK`, `IDENTITY` | Identificador único del aviso emitido. |
| `NOTIFICACION` | `id_solicitud` | `INT` | No | `FK -> SOLICITUD` | Solicitud relacionada con la notificación (`RF-10`). |
| `NOTIFICACION` | `fecha_envio` | `DATETIME2` | No | — | Fecha y hora de envío o intento de envío. |
| `NOTIFICACION` | `estado_envio` | `VARCHAR(25)` | No | `CHECK` | Resultado del envío (`Pendiente`, `Enviada`, `Fallida`). |
