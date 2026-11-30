# proyecto-integrador-uml-Grupo5

## Descripción del proyecto
El Sistema de **Gestión de Atención Directa** es la propuesta de diseño desarrollada por este equipo; para resolver la dificultad de dispersión de información, seguimiento manual, conflictos de citas, pérdida del historial y para generar reportes de la institución. El proyecto abarca el análisis de requisitos, el modelado UML, la arquitectura y el diseño de persistencia.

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
* **Análisis**
  * [Problema y alcance](./01-analisis/problema-y-alcance.md) 
  * [Reglas y criterios](./01-analisis/reglas-y-criterios.md) 
  * [Requisitos](./01-analisis/requisitos.md) 
  * [Trazabilidad](./01-analisis/trazabilidad.md) 
* **Modelado UML**
  *[Diagramas UML](./02-modelo-uml/diagramas-uml.md)
* **Estructura SQL**
  * [Modelo de datos](./03-persistencia/modelo-datos.sql)
  * [Diccionario de datos](./03-persistencia/Diccionario-datos)
  * [SQL](./03-persistencia/Base_Instituto.sql)
* **Scrum**
  * [Backlogs](./04-scrum/product-backlog.md)
  * [Srpint backlogs](./04-scrum/sprint-backlog.md)
  * [En retrospectiva](./04-scrum/retrospectiva.md)
* **Validación**
  * [Informe de validación](./05-validacion/validacion.md)
* **Video:**
  [Guion](./06-video/guion-video.md)
  [Video](./06-video/video.mp4)

## Instrucciones para abrir el archivo `.mdj`
1. Descarga, clona el repositorio público desde GitHub, o Descarga directamente el archivo `proyecto.mdj` dentro de la carpeta `02-modelo-uml`.
2. Abre **StarUML versión 5.1.0** (compatible con archivos `.mdj` de StarUML v5).
3. Ve a **File > Open** y selecciona el archivo `proyecto.mdj` ya sea con o sin el repositorio.
**Listo**

## Descripción del modelo de datos
El modelo lógico se deriva directamente del diagrama de clases y organiza las entidades principales (usuario, estudiantes, personal, solicitudes, categorías, citas, historial de seguimiento y notificaciones), resolviendo las relaciones de muchos a muchos mediante tablas intermedias, definiendo claves primarias (PK) y foráneas (FK), y aplicando normalización e integridad referencial en SQL Server.

## Video explicativo (2 minutos)
* <video width="100%" controls src="./06-video/video.mp4"> Tu navegador no soporta la reproducción de video.</video>

## Resumen de Scrum y conclusiones
* **Resumen de Scrum:** El trabajo se organizó en sprints enfocados en requisitos, comportamiento UML, arquitectura/clases, persistencia y validación/defensa, registrando backlogs, avances, impedimentos y retrospectiva en `04-scrum/`.
* **Conclusiones:** *(Completar con los aprendizajes clave del diseño, la coherencia entre modelos y las decisiones de calidad adoptadas)*.
