## Retrospectiva
# Retrospectiva del Proyecto — Sistema Integral de Gestión de Atención Universitaria

[Página principal](../README.md)

## 1. Qué funcionó bien
* **División clara de roles laborales:** Asignar responsabilidades específicas desde el inicio (análisis, modelado UML, persistencia, calidad y coordinación) evitó duplicidad de esfuerzos y permitió trabajar en paralelo.
* **Trazabilidad directa con requisitos:** Vincular cada ítem del Product Backlog con los códigos de requisitos (`RF-01` a `RF-11`) y reglas de negocio (`RN-01` a `RN-07`) facilitó comprobar que ningún flujo quedara sin modelar.
* **Revisiones cruzadas antes de integrar:** Contrastar el diagrama de clases en StarUML v5 con el modelo lógico de datos permitió corregir cardinalidades y claves foráneas antes de generar el script SQL.

## 2. Qué debe mejorar
* **Estandarización temprana de nomenclatura:** Durante los primeros sprints surgieron variaciones en los nombres de operaciones y atributos entre los diagramas de secuencia, clases y tablas, lo que requirió retrabajo de limpieza.
* **Estimación del tiempo de cierre e integración:** Se subestimó el tiempo requerido para exportar diagramas legibles, redactar el informe de validación y producir el video de 2 minutos.
* **Frecuencia de sincronización:** Las reuniones de seguimiento en las primeras iteraciones fueron muy espaciadas, retrasando la resolución de dudas sobre reglas de negocio.

## 3. Acciones a tomar en un proyecto real
* **Definir un glosario y guía de estilo en el Sprint 1:** Establecer convenciones estrictas de nombres (clases, métodos, estados y columnas SQL) antes de iniciar cualquier artefacto.
* **Implementar sincronizaciones breves (Check-ins cada 48 horas):** Realizar reuniones cortas para destrabar impedimentos de diseño arquitectónico o persistencia sin esperar al cierre del sprint.
* **Aplicar una lista de verificación (Definition of Done):** Validar enlaces, exportaciones de StarUML y cumplimiento de formato antes de subir cambios a la rama principal del repositorio.
