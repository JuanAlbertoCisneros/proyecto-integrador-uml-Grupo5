# proyecto-integrador-uml-Grupo5

## Descripción del proyecto
El **Sistema de Gestión de Atención Directa** es la propuesta de diseño desarrollada por este equipo; para resolver la dificultad de dispersión de información, seguimiento manual, conflictos de citas, pérdida del historial y para generar reportes de la institución. El proyecto abarca el análisis de requisitos, el modelado UML, la arquitectura y el diseño de persistencia.

## Objetivo y alcance
#### **Objetivo general**
Analizar, modelar y diseñar un sistema integral que centralice las solicitudes estudiantiles, asigne responsables, administre citas sin conflictos, conserve el historial de atención y facilite reportes para la toma de decisiones.
#### **Alcance funcional**
Registro y consulta de estudiantes; registro y categorización de solicitudes; asignación a personal responsable; programación, modificación y cancelación de citas; consulta de estado e historial; registro de resultados, observaciones y cierre; administración de usuarios, roles y permisos; notificaciones; y reportes de solicitudes, tiempos y carga de trabajo.
#### **Fuera de alcance**
*(Detallar aquí lo que el equipo excluyó explícitamente, por ejemplo: pasarela de pagos en línea, aplicación móvil nativa o integración en producción con sistemas académicos externos no modelados).*

## Integrantes y roles laborales
* **Alexa Nicole Márquez Fernández** - 17-3920-2025
* **Juan Alberto Cisneros Ayala** - 27-2794-2026
* **Claudia Carolina Martinez Pérez** - 25-1225-2025

## Herramientas utilizadas
* **Modelado UML:** StarUML versión 5.1.0
* **Base de datos** SQL Server
* **Documentación** GitHub.

## Enlaces a documentos y diagramas
* **Análisis:** [Documento de análisis]
  * [Problema y alcance](./01-analisis/problema-y-alcance.md) 
  * [Problema y alcance](./01-analisis/reglas-y-criterios.md) 
  * [Problema y alcance](./01-analisis/requisitos.md) 
  * [Problema y alcance](./01-analisis/trazabilidad.md) 
* **Modelado UML:** [Archivo editable proyecto.mdj](./02-modelo-uml/proyecto.mdj) y [Diagramas exportados](./02-modelo-uml/exportaciones/)
* **Estructura SQL:** [Modelo lógico, diccionario y script SQL](./03-persistencia/Base_Instituto.sql)
* **Scrum:** [Backlogs, seguimiento y retrospectiva](./04-scrum/)
* **Validación:** [Informe de validación](./05-validacion/)
* **Presentación:** [Presentación para defensa](./07-presentacion/)

## Instrucciones para abrir el archivo `.mdj`
1. Descarga o clona el repositorio público desde GitHub.
2. Abre **StarUML versión 5.1.0** (compatible con archivos `.mdj` de StarUML v5).
3. Ve a **File > Open** y selecciona `02-modelo-uml/proyecto.mdj`.
4. Explora los diagramas en el *Model Explorer* o revisa las imágenes exportadas en `02-modelo-uml/exportaciones/`.

## Descripción del modelo de datos
El modelo lógico se deriva directamente del diagrama de clases y organiza las entidades principales (estudiantes, solicitudes, categorías, citas, personal/usuarios, historial de seguimiento y notificaciones), resolviendo las relaciones de muchos a muchos mediante tablas intermedias, definiendo claves primarias (PK) y foráneas (FK), y aplicando normalización e integridad referencial en SQL Server.

## Video explicativo (2 minutos)
* **Archivo en el repositorio:**.

## Resumen de Scrum y conclusiones
* **Resumen de Scrum:** El trabajo se organizó en sprints enfocados en requisitos, comportamiento UML, arquitectura/clases, persistencia y validación/defensa, registrando backlogs, avances, impedimentos y retrospectiva en `04-scrum/`.
* **Conclusiones:** *(Completar con los aprendizajes clave del diseño, la coherencia entre modelos y las decisiones de calidad adoptadas)*.
