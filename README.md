# proyecto-integrador-uml-Grupo5

## Descripción del proyecto
El **Sistema Integral de Gestión de Atención Universitaria** es la propuesta de diseño desarrollada por nuestro equipo, actuando como consultora, para resolver la dispersión de información, el seguimiento manual, los conflictos de citas, la pérdida de historial y la dificultad para generar reportes en la atención estudiantil de una institución de educación superior[cite: 2]. El proyecto abarca el análisis de requisitos, el modelado UML, la arquitectura, el diseño de persistencia y la gestión ágil mediante Scrum[cite: 2, 5].

## Objetivo y alcance
* **Objetivo general:** Analizar, modelar y diseñar un sistema integral que centralice las solicitudes estudiantiles, asigne responsables, administre citas sin conflictos, conserve el historial de atención y facilite reportes para la toma de decisiones[cite: 2].
* **Alcance funcional:** Registro y consulta de estudiantes; registro y categorización de solicitudes; asignación a personal responsable; programación, modificación y cancelación de citas; consulta de estado e historial; registro de resultados, observaciones y cierre; administración de usuarios, roles y permisos; notificaciones; y reportes de solicitudes, tiempos y carga de trabajo[cite: 2].
* **Fuera de alcance:** *(Detallar aquí lo que el equipo excluyó explícitamente, por ejemplo: pasarela de pagos en línea, aplicación móvil nativa o integración en producción con sistemas académicos externos no modelados)[cite: 3].*

## Integrantes y roles laborales
* **Alexa Nicole Márquez Fernández** (17-3920-2025) — *[Rol laboral, p. ej.: Analista de Requisitos y Líder de Documentación]*[cite: 2, 6]
* **Juan Alberto Cisneros Ayala** (27-2794-2026) — *[Rol laboral, p. ej.: Arquitecto UML y Especialista en Comportamiento]*[cite: 2, 6]
* **Claudia Carolina Martínez Pérez** (25-1225-2025) — *[Rol laboral, p. ej.: Especialista en Persistencia, Scrum Master y Validación]*[cite: 2, 6]

## Herramientas utilizadas
* **Modelado UML:** StarUML versión 5.1.0[cite: 1, 4]
* **Base de datos / Persistencia:** SQL Server[cite: 4]
* **Documentación y control de versiones:** Microsoft Word y GitHub[cite: 1, 6]

## Enlaces a documentos y diagramas
* **Análisis:** [Documento de análisis](./01-analisis/)
* **Modelado UML:** [Archivo editable proyecto.mdj](./02-modelo-uml/proyecto.mdj) y [Diagramas exportados](./02-modelo-uml/exportaciones/)
* **Persistencia:** [Modelo lógico, diccionario y script SQL](./03-persistencia/)
* **Scrum:** [Backlogs, seguimiento y retrospectiva](./04-scrum/)
* **Validación:** [Informe de validación](./05-validacion/)
* **Presentación:** [Presentación para defensa](./07-presentacion/)

## Instrucciones para abrir el archivo `.mdj`
1. Descarga o clona el repositorio público desde GitHub[cite: 6].
2. Abre **StarUML versión 5.1.0** (compatible con archivos `.mdj` de StarUML v5)[cite: 1, 4].
3. Ve a **File > Open** y selecciona `02-modelo-uml/proyecto.mdj`[cite: 6].
4. Explora los diagramas en el *Model Explorer* o revisa las imágenes exportadas en `02-modelo-uml/exportaciones/`[cite: 4, 6].

## Descripción del modelo de datos
El modelo lógico se deriva directamente del diagrama de clases y organiza las entidades principales (estudiantes, solicitudes, categorías, citas, personal/usuarios, historial de seguimiento y notificaciones), resolviendo las relaciones de muchos a muchos mediante tablas intermedias, definiendo claves primarias (PK) y foráneas (FK), y aplicando normalización e integridad referencial en SQL Server[cite: 4].

## Video explicativo (2 minutos)
* **Archivo en el repositorio:** [solucion-2-minutos.mp4](./06-video/solucion-2-minutos.mp4)[cite: 6, 7]
* *(Opcional)* **Enlace externo de respaldo:** *[Pegar enlace si también lo subieron a otra plataforma, asegurándote de que el archivo `.mp4` esté en `06-video/`]*

## Resumen de Scrum y conclusiones
* **Resumen de Scrum:** El trabajo se organizó en sprints enfocados en requisitos, comportamiento UML, arquitectura/clases, persistencia y validación/defensa, registrando backlogs, avances, impedimentos y retrospectiva en `04-scrum/`[cite: 5, 6].
* **Conclusiones:** *(Completar con los aprendizajes clave del diseño, la coherencia entre modelos y las decisiones de calidad adoptadas)*[cite: 4, 6].
