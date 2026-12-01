# proyecto-integrador-uml-Grupo5

## Descripción del proyecto
El **Sistema Integral de Gestión de Atención Universitaria (Gestión de Atención Directa)** es la propuesta de análisis, modelado y diseño desarrollada por este equipo para resolver la dispersión de información, el seguimiento manual, los conflictos de horarios en citas, la pérdida del historial y la dificultad para generar reportes institucionales. El proyecto abarca el análisis de requisitos, el modelado UML completo en StarUML v5, la arquitectura de software, el diseño de persistencia en SQL Server y la gestión ágil bajo Scrum.

## Objetivo y alcance

### Objetivo general
Analizar, modelar y diseñar un sistema integral que centralice las solicitudes estudiantiles, asigne responsables, administre citas sin conflictos, conserve el historial de atención y facilite reportes para la toma de decisiones.

### Alcance funcional
* Registro y consulta única de estudiantes (`RF-01`).
* Registro y categorización de solicitudes de atención (`RF-02`, `RF-03`).
* Asignación y redistribución de solicitudes a personal responsable (`RF-04`).
* Programación, modificación y cancelación de citas validando disponibilidad horaria (`RF-05`, `RF-06`).
* Consulta de estado actual e historial cronológico de solicitudes (`RF-07`).
* Registro de resultados, observaciones, cierre y reapertura autorizada (`RF-08`).
* Administración de usuarios, roles y permisos (`RF-09`).
* Emisión de notificaciones de cambios relevantes mediante servicio externo (`RF-10`).
* Generación de reportes de solicitudes, tiempos de atención y carga de trabajo (`RF-11`).

### Fuera de alcance
* Implementación, despliegue en servidores productivos o desarrollo de código fuente de interfaz/backend (el encargo cubre análisis, modelado UML, arquitectura y diseño de persistencia).
* Gestión de pagos, cobros de aranceles o contabilidad institucional.
* Desarrollo de aplicaciones móviles nativas (iOS/Android) o integración con sistemas externos académicos no contemplados en el alcance.

## Integrantes y roles laborales
*(En equipos de tres integrantes se combinan responsabilidades cubriendo los seis roles definidos en la guía)*:

* **Juan Alberto Cisneros Ayala** (`27-2794-2026`) — *Arquitecto de Software y Modelador UML* / *Analista de Sistemas y Requisitos* / *Diseñador de Datos y Persistencia* (diagrama de clases integrado, arquitectura de paquetes/componentes/despliegue, modelo lógico, diccionario y script SQL, levantamiento de alcance, requisitos, trazabilidad y diagramas de comportamiento).
* **Claudia Carolina Martínez Pérez** (`25-1225-2025`) — *Scrum Master y Coordinadora* / *Analista de Procesos e Interacciones* / *Responsable de Calidad, Integración y Documentación* (gestión de Product/Sprint Backlogs, seguimiento, retrospectiva, validación integral, reglas de negocio y consolidación del repositorio).
* **Alexa Nicole Marquez Fernandez** (17-3920-2025) — Analista de Sistemas y Requisitos / Apoyo en Gestión Scrum (descripción del problema y justificación, objetivos, alcance, identificación de interesados y actores, requisitos funcionales y no funcionales, reglas de negocio, criterios de aceptación, diagrama de casos de uso, elaboración del Product Backlog y Sprint Backlog).

## Herramientas utilizadas
* **Modelado UML:** StarUML versión 5.1.0 (archivo fuente `.mdj` y exportaciones `.png`).
* **Base de datos y persistencia:** Microsoft SQL Server (modelo lógico relacional y script DDL).
* **Gestión y documentación:** GitHub (control de versiones, Markdown y Mermaid).

## Enlaces a documentos y diagramas
* **01. Análisis (`01-analisis/`)**
  * [Problema, objetivos y alcance](01-analisis/problema-y-alcance.md)
  * [Reglas de negocio y criterios de aceptación](01-analisis/reglas-y-criterios.md)
  * [Requisitos funcionales y no funcionales](01-analisis/requisitos.md)
  * [Matriz de trazabilidad](01-analisis/trazabilidad.md)
* **02. Modelado UML (`02-modelo-uml/`)**
  * [Guía de diagramas UML (Casos de uso, Actividad, Secuencia, Comunicación, Estados, Clases, Paquetes, Componentes y Despliegue)](02-modelo-uml/diagramas-uml.md)
  * [Archivo editable StarUML v5 (`proyecto.mdj`)](02-modelo-uml/proyecto.mdj)
* **03. Persistencia (`03-persistencia/`)**
  * [Modelo lógico de datos](03-persistencia/modelo-datos.md)
  * [Diccionario de datos](03-persistencia/diccionario-datos.md)
  * [Script SQL Server (`Base_Instituto.sql`)](03-persistencia/Base_Instituto.sql)
* **04. Gestión Scrum (`04-scrum/`)**
  * [Product Backlog](04-scrum/product-backlog.md)
  * [Sprint Backlogs y seguimiento](04-scrum/sprint-backlogs.md)
  * [Retrospectiva del equipo](04-scrum/retrospectiva.md)
* **05. Validación y Calidad (`05-validacion/`)**
  * [Informe de validación y decisiones de calidad](05-validacion/validacion.md)
* **06. Video Explicativo (`06-video/`)**
  * [Guion y enlace al video de 2 minutos](06-video/README.md)
* **07. Presentación y Defensa (`07-presentacion/`)**
  * [Guía de presentación y distribución de defensa](07-presentacion/README.md)

## Instrucciones para abrir el archivo `.mdj`
1. Descarga o clona este repositorio público desde GitHub, o descarga directamente el archivo `proyecto.mdj` ubicado dentro de la carpeta `02-modelo-uml/`.
2. Abre **StarUML versión 5.1.0** (o superior compatible con formato `.mdj` de StarUML v5).
3. Ve a **File > Open** y selecciona el archivo `proyecto.mdj`.
4. En el panel izquierdo (*Model Explorer* / *Working Diagrams*), despliega cada paquete para visualizar y editar los 9 diagramas del sistema.

## Descripción del modelo de datos
El modelo lógico se deriva directamente del diagrama de clases integrado y organiza las entidades principales (`usuario`, `rol`, `permiso`, `estudiante`, `categoria_solicitud`, `solicitud`, `cita`, `historial_solicitud` y `notificacion`). Resuelve las relaciones muchos a muchos mediante tablas intermedias (`rol_permiso` y `usuario_rol`), aplica normalización hasta Tercera Forma Normal (3FN) y garantiza la integridad referencial y reglas de negocio mediante claves primarias (`PK`), foráneas (`FK`) y restricciones `CHECK` en SQL Server.

## Video explicativo (2 minutos)
* **Ubicación en repositorio:** [`06-video/`](06-video/README.md) (`solucion-2-minutos.mp4`).
* **Contenido:** Síntesis de 2 minutos exactos cubriendo el problema universitario, la solución propuesta, los diagramas UML representativos, la arquitectura/persistencia y los beneficios operativos.
<video width="100%" controls>
  <source src="./06-video/01-Video.mp4" type="video/mp4">
  Your browser does not support HTML video.
</video>


## Resumen de Scrum y conclusiones
* **Resumen de Scrum:** El desarrollo se organizó en 5 sprints iterativos enfocados en análisis/alcance, comportamiento UML, estructura/arquitectura, persistencia e integración/validación, documentando Product Backlog, Sprint Backlogs, seguimiento de impedimentos y retrospectiva en `04-scrum/`.
* **Conclusiones:** La aplicación disciplinada de UML junto con trazabilidad desde los requisitos hasta el modelo lógico de datos permitió diseñar una solución coherente, desacoplada y auditable. Separar la lógica de negocio, la seguridad basada en roles y la integración con servicios externos de notificación asegura que el sistema sea mantenible, evite conflictos operativos en la atención estudiantil y respalde la toma de decisiones institucionales.
