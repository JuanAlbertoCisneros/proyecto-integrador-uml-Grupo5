# Modelo lógico de datos — Sistema de 'Gestión de Atención Directa'
**[Pagina principal](../README.md)**

Motor de referencia: **SQL Server**. Coherente con el modelo de clases UML (`Estudiante`, `Usuario`, `Rol`, `Permiso`, `PersonalAtencion`, `Coordinador`, `Administrador`, `CategoriaSolicitud`, `Solicitud`, `Cita`, `HistorialSolicitud`, `Notificacion`)

## 1. Diagrama lógico (relaciones y cardinalidades)

```mermaid
erDiagram
  ESTUDIANTE ||--o{ SOLICITUD : "registra (1:0..*)"
  CATEGORIA_SOLICITUD ||--o{ SOLICITUD : "clasifica (1:0..*)"
  USUARIO ||--o| PERSONAL_ATENCION : "es_un (1:0..1)"
  USUARIO ||--o| COORDINADOR : "es_un (1:0..1)"
  USUARIO ||--o| ADMINISTRADOR : "es_un (1:0..1)"
  USUARIO ||--|{ USUARIO_ROL : "posee (1:1..*)"
  ROL ||--|{ USUARIO_ROL : "asigna (1:1..*)"
  ROL }o--o{ ROL_PERMISO : "tiene (0..*)"
  PERMISO }o--o{ ROL_PERMISO : "habilita (0..*)"
  PERSONAL_ATENCION |o--o{ SOLICITUD : "atiende (0..1:0..*)"
  SOLICITUD ||--o{ CITA : "genera (1:0..*)"
  PERSONAL_ATENCION ||--o{ CITA : "conduce (1:1:0..*)"
  SOLICITUD ||--|{ HISTORIAL_SOLICITUD : "conserva (1:1..*)"
  SOLICITUD ||--o{ NOTIFICACION : "dispara (1:0..*)"
```
Diagrama provisionado por IA.
