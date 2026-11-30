# Guía de modelado UML — Sistema de 'Gestión de Atención Directa'.
**[Pagina principal](../README.md)**

Herramienta de modelado: **StarUML versión 5** (archivo fuente: [proyecto.mdj](./proyecto.mdj)).

Para abrir el archivo proyecto.mdj, hace falta descargarlo y abrirlo en su aplicacion de StarUML, version 5.1.0. y accesar de manera individual a cada uno desde el apartado llamado "Working diagrams"

## 1. Casos de uso ([01-casos-de-uso.png](./01-Caso-de-uso.png))
* **Límite del sistema:** Sistema Integral de Gestión de Atención Universitaria.
* **Actores:** Estudiante, Personal de atención, Coordinador, Administrador y Servicio externo de notificaciones.
* **[Requisitos](../01-analisis/requisitos.md)**
* **Casos de uso principales:** Reglas 
  * Registrar solicitud de atención (`RF-02`, `RF-03`)
  * Consultar estado e historial de solicitud (`RF-07`)
  * Asignar solicitud a responsable (`RF-04`)
  * Programar, modificar y cancelar cita (`RF-05`, `RF-06`)
  * Registrar resultados y cerrar solicitud (`RF-08`)
  * Reabrir solicitud cerrada (`RF-08`)
  * Administrar usuarios, roles y permisos (`RF-09`)
  * Generar reportes de gestión (`RF-11`)
* **Relaciones:** `<<include>>` (por ejemplo, validar permisos/autenticación o registrar en historial) y `<<extend>>` (por ejemplo, notificar cambio relevante vía Servicio externo de notificaciones).
<img width="100%" height="relative" alt="01-Caso-de-uso.png" src="./IMGs/01-Caso-de-uso.png" />

## 2. Actividad (`02-actividad.png`)
* **Proceso modelado:** Atención integral de una solicitud desde su registro hasta su cierre (incluyendo asignación, programación/reprogramación de cita y resolución).
* **Carriles / responsabilidades:** Estudiante, Coordinador, Personal de atención y Sistema.
* **Decisiones y flujos alternativos:** ¿Categoría válida?, ¿Responsable asignado?, ¿Existe conflicto de horario al agendar cita?, ¿Requiere cita presencial/virtual?, ¿Se aprueba cierre o reapertura?
<img width="100%" height="relative" alt="02-Actividad" src="./IMGs/02-Actividad.png" />

## 3. Secuencia (`03-secuencia.png`)
* **[Reglas](../01-analisis/reglas-y-criterios.md)**
* **[Requisitos](../01-analisis/requisitos.md)**
* **Escenario representativo:** Programación o reprogramación de una cita asociada a una solicitud (`RF-05` / `RF-06`, `RN-04`, `RN-05`, `RF-10`).
* **Líneas de vida y mensajes:**
  1. Personal de atención / Coordinador solicita programar/modificar cita en la interfaz/controlador.
  2. El controlador verifica permisos (`RN-03`, `RN-07`) y consulta disponibilidad del responsable en el rango horario (`RN-04`).
  3. Si hay conflicto, rechaza y devuelve error; si está disponible, guarda la cita, actualiza el historial (`RN-05`) e invoca al Servicio externo de notificaciones (`RF-10`).
<img width="100%" height="relative" alt="03-Secuencia" src="./IMGs/03-Secuencia.png" />

## 4. Comunicación (`04-comunicacion.png`)
* **[Reglas](../01-analisis/reglas-y-criterios.md)**
* **[Requisitos](../01-analisis/requisitos.md)**
* **Escenario representativo:** Registro de resultados y cierre de solicitud (`RF-08`, `RN-05`, `RN-06`, `RF-10`).
* **Colaboración:** Muestra los objetos participantes (`ControladorAtencion`, `Solicitud`, `HistorialSolicitud`, `NotificadorExterno`) y los mensajes numerados en orden lógico para registrar observaciones/resultado, cambiar estado a *Cerrada*, guardar entrada en historial y emitir notificación.
<img width="100%" height="relative" alt="04-Comunicacion" src="./IMGs/04-Comunicacion.png" />

## 5. Máquina de estados (`05-estados-solicitud.png`)
* **[Reglas](../01-analisis/reglas-y-criterios.md)**
* **[Requisitos](../01-analisis/requisitos.md)**
* **Entidad modelada:** `Solicitud`.
* **Estados sugeridos:**
  * `Registrada` (estado inicial al crearse con `RF-02`)
  * `Asignada` (al asignarse responsable con `RF-04`)
  * `EnAtencion` (al iniciar gestión o tener cita activa)
  * `PendienteCita` *(opcional si se separa espera de cita)*
  * `Cerrada` (al registrar resultado y cerrar con `RF-08`; conserva historial según `RN-06`)
  * `Reabierta` (transición controlada desde `Cerrada` hacia `EnAtencion` o `Asignada` solo con autorización)
* **Transiciones:** Etiquetadas con evento, guarda `[condición]` y efecto/acción (ej. registrar en historial).
<img width="100%" height="relative" alt="05-Estados-solicitud" src="./IMGs/05-Estados-solicitud.png" />

## 6. Clases (`06-clases.png` — modelo integrado)
* **Clases principales, atributos clave, operaciones y visibilidad (`+`, `-`, `#`):**
  * `Estudiante`: `-idEstudiante`, `-codigoUnico`, `-nombre`, `-correo` | `+consultarSolicitudes()`
  * `Usuario`: `-idUsuario`, `-nombreUsuario`, `-activo` | `+autenticar()`, `+tienePermiso(permiso)`
  * `Rol` y `Permiso`: `Rol` (`-idRol`, `-nombre`), `Permiso` (`-idPermiso`, `-codigo`)
  * `PersonalAtencion` (hereda de `Usuario` o se asocia): `-idPersonal`, `-especialidad`, `-disponible` | `+atenderSolicitud()`
  * `Coordinador` (hereda de `Usuario` o se asocia): `-idCoordinador`, `-area` | `+asignarSolicitud()`, `+generarReporte()`
  * `Administrador` (hereda de `Usuario` o se asocia): `-idAdmin` | `+administrarUsuarios()`
  * `Solicitud`: `-idSolicitud`, `-fechaRegistro`, `-estado`, `-observaciones`, `-resultado` | `+asignarResponsable()`, `+cambiarEstado()`, `+cerrar()`, `+reabrir()`
  * `CategoriaSolicitud`: `-idCategoria`, `-nombre`, `-descripcion`
  * `Cita`: `-idCita`, `-fechaHoraInicio`, `-fechaHoraFin`, `-estadoCita`, `-motivo` | `+validarConflicto()`, `+reprogramar()`, `+cancelar()`
  * `HistorialSolicitud`: `-idHistorial`, `-fechaCambio`, `-estadoAnterior`, `-estadoNuevo`, `-detalle` | `+registrarEvento()`
  * `Notificacion`: `-idNotificacion`, `-fechaEnvio`, `-canal`, `-estadoEnvio` | `+enviar()`
* **Multiplicidades de referencia:**
  * `Estudiante "1-M" Solicitud`
  * `CategoriaSolicitud "1-M" Solicitud`
  * `PersonalAtencion "0/1-M" Solicitud` (responsable asignado)
  * `Solicitud "1-M" Cita`
  * `PersonalAtencion "1-M" Cita`
  * `Solicitud "1-M" HistorialSolicitud` (composición: el historial pertenece al ciclo de vida de la solicitud)
  * `Solicitud "1-M" Notificacion`
  * `Rol "1/M-M" Permiso` (resuelta en persistencia mediante tabla intermedia)
<img width="100%" height="relative" alt="06-Clases" src="./IMGs/06-Clases.png" />

## 7. Paquetes (`07-paquetes.png`)
* **Paquetes lógicos y dependencias:**
  * `Presentacion / Interfaz` -> depende de `Aplicacion / Servicios`
  * `Aplicacion / Servicios` -> depende de `Dominio` e `Integracion`
  * `Dominio` (entidades, estados, reglas de negocio)
  * `Persistencia` -> depende de `Dominio`
  * `Integracion` (adaptador/cliente para Servicio externo de notificaciones)
  * `Seguridad` (usuarios, roles y permisos) y `Reportes`
<img width="100%" height="relative" alt="07-Paquetes" src="./IMGs/07-Paquetes.png" />

## 8. Componentes (`08-componentes.png`)
* **Componentes principales, interfaces provistas/requeridas y dependencias:**
  * `ModuloGestionSolicitudes`
  * `ModuloGestionCitas`
  * `ModuloSeguridadAccesos`
  * `ModuloReportes`
  * `AdaptadorNotificaciones` (conecta con el servicio externo de notificaciones)
  * `AccesoDatos` (persiste sobre la base de datos)
<img width="100%" height="relative" alt="08-Componentes" src="./IMGs/08-Componentes.png" />

## 9. Despliegue (`09-despliegue.png`)
* **Nodos y artefactos:**
  * Nodo **Cliente / Navegador Web** (interfaz web de estudiantes y personal/coordinadores/administradores).
  * Nodo **Servidor de Aplicaciones** (alberga artefactos de lógica de negocio, seguridad, reportes y adaptador de notificaciones).
  * Nodo **Servidor de Base de Datos** (alberga la base de datos relacional en SQL Server).
  * Nodo/Sistema externo **Servicio Externo de Notificaciones** (comunicación vía red/API).
<img width="100%" height="relative" alt="Captura de pantalla" src="./IMGs/09-Despliegue.png" />
