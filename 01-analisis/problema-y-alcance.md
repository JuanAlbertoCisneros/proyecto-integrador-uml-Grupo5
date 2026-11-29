# Problema, objetivos y alcance — Sistema Integral de Gestión de Atención Universitaria
**[Pagina principal](../README.md)**
## 1. Descripción del problema
Una institución de educación superior recibe solicitudes de atención estudiantil a través de distintos canales, lo que genera dispersión de la información y dependencia de registros manuales. Esta situación provoca que no siempre sea posible identificar con rapidez quién es responsable de cada caso, que ocurran conflictos al programar citas, que se pierda el historial de atención y que resulte difícil elaborar reportes confiables para la toma de decisiones.

## 2. Justificación
Centralizar la recepción, asignación y seguimiento de las solicitudes estudiantiles permite ordenar la operación diaria del área de atención, evitar choques de horarios en las citas, conservar un historial auditable de cada caso y disponer de métricas claras sobre solicitudes, tiempos de atención y carga de trabajo.

## 3. Objetivos
* **Objetivo general:** Analizar, modelar y diseñar un sistema integral que centralice las solicitudes de atención estudiantil, asigne responsables, administre citas sin conflictos, conserve el historial y genere información útil para la toma de decisiones.
* **Objetivos específicos:**
  * Identificar interesados, actores, alcance, requisitos funcionales y no funcionales.
  * Representar los procesos y el comportamiento del sistema mediante diagramas UML en StarUML versión 5.
  * Diseñar la estructura estática, organización modular, arquitectura y modelo lógico de datos coherente con el modelo de clases.
  * Documentar decisiones de calidad, evidencias de Scrum y validación de consistencia entre artefactos.

## 4. Alcance funcional de referencia
El sistema contempla, como mínimo, las siguientes capacidades:
* Registrar y consultar estudiantes.
* Registrar y categorizar solicitudes de atención.
* Asignar solicitudes a personal responsable.
* Programar, modificar y cancelar citas.
* Consultar estado e historial de solicitudes.
* Registrar resultados, observaciones y cierre de atención.
* Administrar usuarios, roles y permisos.
* Emitir notificaciones de cambios relevantes.
* Generar reportes de solicitudes, tiempos de atención y carga de trabajo.

## 5. Elementos fuera de alcance
* Implementación o puesta en marcha de un sistema en producción (el encargo se enfoca en análisis, modelado UML, arquitectura y diseño de persistencia).
* Gestión de pagos, aranceles o contabilidad institucional.
* Desarrollo de aplicaciones móviles nativas.

## 6. Interesados y actores
* **Estudiante:** Registra solicitudes y consulta estados, citas y resultados.
* **Personal de atención:** Gestiona solicitudes asignadas, programa citas y registra resultados.
* **Coordinador:** Supervisa la operación, distribuye carga y consulta reportes.
* **Administrador:** Administra usuarios, roles, permisos y parámetros.
* **Servicio externo de notificaciones:** Apoya el envío de avisos cuando corresponda.
* **Otros interesados:** Autoridades académicas/dirección (consumidoras de reportes gerenciales) y personal de soporte/TI (mantenimiento y operación del entorno).
