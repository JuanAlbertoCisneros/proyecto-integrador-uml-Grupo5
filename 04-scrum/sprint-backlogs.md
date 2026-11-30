# Sprint Backlogs
**[Pagina principal](../README.md)**

* **Sprint 1 — Requisitos y alcance:**
  * *Tareas:* Levantar problema, objetivos, alcance/exclusiones, actores, requisitos (`RF-01`–`RF-11`, `RNF-01`–`RNF-06`), reglas, criterios de aceptación y casos de uso base.
  * *Incremento:* Documentación inicial en `01-analisis/`.
* **Sprint 2 — Comportamiento:**
  * *Tareas:* Elaborar diagramas de casos de uso, actividad, secuencia, comunicación y máquina de estados en StarUML v5.
  * *Incremento:* Modelos de comportamiento en `02-modelo-uml/`.
* **Sprint 3 — Estructura y arquitectura:**
  * *Tareas:* Diseñar diagramas de clases, paquetes, componentes y despliegue coherentes con el comportamiento.
  * *Incremento:* Modelos estructurales y arquitectónicos en `02-modelo-uml/`.
* **Sprint 4 — Persistencia e integración:**
  * *Tareas:* Construir modelo lógico, diccionario de datos, decisiones de calidad y script SQL para SQL Server alineado con las clases.
  * *Incremento:* Artefactos de base de datos y calidad en `03-persistencia/`.
* **Sprint 5 — Validación y presentación:**
  * *Tareas:* Revisar trazabilidad y consistencia entre artefactos, grabar video de 2 minutos, armar presentación y publicar repositorio público en GitHub.
  * *Incremento:* Repositorio completo listo para entrega y defensa.
 ---

## Registro de Seguimiento, Impedimentos y Acuerdos

| Sprint | Avance logrado | Impedimento identificado | Acuerdo y resolución |
| :--- | :--- | :--- | :--- |
| **Sprint 1** | Definición del problema, alcance, exclusiones, 11 RF, 6 RNF, reglas de negocio y casos de uso base[cite: 11]. | Ambigüedad en los criterios de reapertura de solicitudes cerradas y validación de cruces de horario[cite: 3]. | Documentar las reglas `RN-04` y `RN-06` exigiendo autorización de coordinador para reaperturas y bloqueo automático de horarios simultáneos[cite: 3, 10]. |
| **Sprint 2** | Elaboración de diagramas de actividad, secuencia, comunicación y máquina de estados en StarUML v5[cite: 11]. | Inconsistencia inicial entre los estados del ciclo de vida de la solicitud y los mensajes del diagrama de secuencia[cite: 3, 4]. | Estandarizar los nombres de estados (`Registrada`, `Asignada`, `En Atención`, `Cerrada`, `Reabierta`) en todos los diagramas de comportamiento[cite: 6]. |
| **Sprint 3** | Diseño del diagrama de clases integrado, paquetes, componentes y despliegue[cite: 11]. | Duda sobre cómo modelar el envío de avisos sin acoplar el núcleo del sistema a un proveedor específico[cite: 3]. | Desacoplar mediante una interfaz hacia el actor externo *Servicio externo de notificaciones* en paquetes y componentes[cite: 3, 4]. |
| **Sprint 4** | Construcción del modelo lógico, diccionario de datos, decisiones de calidad y script SQL[cite: 11]. | Diferencias menores entre tipos de datos y multiplicidades de clases frente a las claves foráneas en SQL[cite: 4, 6]. | Realizar revisión cruzada entre el Arquitecto UML y el Diseñador de Datos para alinear 100% atributos, PK y FK[cite: 3, 4]. |
| **Sprint 5** | Validación integral de trazabilidad, actualización de documentación en GitHub, video y presentación[cite: 11]. | Restricción de tiempo laboral del equipo para grabar y consolidar entregables el último día[cite: 6]. | Dividir la revisión por carpetas en GitHub y centralizar la integración final antes de la fecha límite[cite: 5, 7]. |
