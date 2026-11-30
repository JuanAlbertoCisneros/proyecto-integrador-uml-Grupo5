# Matriz integral de trazabilidad (Requisitos — Reglas — UML — Persistencia)

[Página principal](../README.md)

| Requisito | Reglas asociadas | Casos de uso base | Diagramas UML vinculados | Entidades / Tablas asociadas |
| :--- | :--- | :--- | :--- | :--- |
| **RF-01** | RN-01, RN-07 | CU-01, CU-07 | Clases, Casos de Uso | `Estudiante`, `Usuario` |
| **RF-02** | RN-01, RN-02, RN-05 | CU-01 | Actividad, Secuencia, Estados, Clases | `Solicitud`, `HistorialSolicitud` |
| **RF-03** | RN-02, RN-07 | CU-01, CU-03 | Actividad, Clases | `Solicitud`, `Categoria` |
| **RF-04** | RN-03, RN-05, RN-07 | CU-03 | Actividad, Secuencia, Estados, Clases | `Solicitud`, `PersonalAtencion`, `HistorialSolicitud` |
| **RF-05** | RN-03, RN-04, RN-05 | CU-04 | Actividad, Secuencia, Comunicación, Clases | `Cita`, `Solicitud`, `PersonalAtencion` |
| **RF-06** | RN-03, RN-04, RN-05 | CU-04 | Secuencia, Comunicación, Estados, Clases | `Cita`, `HistorialSolicitud` |
| **RF-07** | RN-05, RN-07 | CU-02 | Secuencia, Estados, Clases | `Solicitud`, `HistorialSolicitud`, `Cita` |
| **RF-08** | RN-03, RN-05, RN-06, RN-07 | CU-05, CU-06 | Actividad, Secuencia, Estados, Clases | `Solicitud`, `ResultadoAtencion`, `HistorialSolicitud` |
| **RF-09** | RN-07 | CU-07 | Casos de Uso, Clases, Paquetes | `Usuario`, `Rol`, `Permiso` |
| **RF-10** | RN-05 | CU-04, CU-05 | Secuencia, Comunicación, Componentes, Despliegue | `Notificacion`, `Solicitud`, `Cita` |
| **RF-11** | RN-02, RN-05, RN-07 | CU-08 | Casos de Uso, Clases, Paquetes | `Solicitud`, `Cita`, `PersonalAtencion` |
