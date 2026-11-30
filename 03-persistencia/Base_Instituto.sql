-- Crear la base de datos
IF DB_ID(N'atencion_universitaria') IS NULL
BEGIN
    CREATE DATABASE atencion_universitaria;
END;
GO

USE atencion_universitaria;
GO

-- Catálogo de Roles y Permisos (Control de Acceso RBAC)
CREATE TABLE rol (
    id_rol INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(50) NOT NULL UNIQUE,
    descripcion NVARCHAR(255) NULL
);
GO

CREATE TABLE permiso (
    id_permiso INT IDENTITY(1,1) PRIMARY KEY,
    codigo NVARCHAR(60) NOT NULL UNIQUE,
    descripcion NVARCHAR(255) NULL
);
GO

-- Resolución de relación Muchos a Muchos (N:M) entre ROL y PERMISO
CREATE TABLE rol_permiso (
    id_rol INT NOT NULL,
    id_permiso INT NOT NULL,
    CONSTRAINT pk_rol_permiso PRIMARY KEY (id_rol, id_permiso),
    CONSTRAINT fk_rol_permiso_rol FOREIGN KEY (id_rol)
        REFERENCES rol(id_rol) ON DELETE CASCADE,
    CONSTRAINT fk_rol_permiso_permiso FOREIGN KEY (id_permiso)
        REFERENCES permiso(id_permiso) ON DELETE CASCADE
);
GO

-- Usuarios del sistema (Personal de atención, Coordinadores, Administradores)
CREATE TABLE usuario (
    id_usuario INT IDENTITY(1,1) PRIMARY KEY,
    id_rol INT NOT NULL,
    nombre_usuario NVARCHAR(80) NOT NULL UNIQUE,
    nombres NVARCHAR(100) NOT NULL,
    apellidos NVARCHAR(100) NOT NULL,
    correo_institucional NVARCHAR(150) NOT NULL UNIQUE,
    activo BIT NOT NULL DEFAULT 1,
    fecha_creacion DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT fk_usuario_rol FOREIGN KEY (id_rol)
        REFERENCES rol(id_rol)
);
GO

-- Estudiantes (Identificación única institucional - RN-01)
CREATE TABLE estudiante (
    id_estudiante INT IDENTITY(1,1) PRIMARY KEY,
    carnet NVARCHAR(30) NOT NULL UNIQUE,
    nombres NVARCHAR(100) NOT NULL,
    apellidos NVARCHAR(100) NOT NULL,
    correo_institucional NVARCHAR(150) NOT NULL UNIQUE,
    telefono NVARCHAR(20) NULL,
    carrera NVARCHAR(120) NOT NULL,
    activo BIT NOT NULL DEFAULT 1
);
GO

-- Catálogo de Categorías de Solicitud
CREATE TABLE categoria_solicitud (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(80) NOT NULL UNIQUE,
    descripcion NVARCHAR(255) NULL,
    sla_horas INT NOT NULL DEFAULT 48
        CONSTRAINT chk_categoria_sla CHECK (sla_horas > 0),
    activa BIT NOT NULL DEFAULT 1
);
GO

-- Solicitudes de Atención Estudiantil
-- Estados: REGISTRADA -> ASIGNADA -> PENDIENTE_CITA / EN_ATENCION -> CERRADA -> REABIERTA
CREATE TABLE solicitud (
    id_solicitud INT IDENTITY(1,1) PRIMARY KEY,
    codigo_seguimiento NVARCHAR(30) NOT NULL UNIQUE,
    id_estudiante INT NOT NULL,
    id_categoria INT NOT NULL,
    id_responsable INT NULL,
    asunto NVARCHAR(150) NOT NULL,
    descripcion NVARCHAR(MAX) NOT NULL,
    estado NVARCHAR(30) NOT NULL DEFAULT 'REGISTRADA'
        CONSTRAINT chk_solicitud_estado CHECK (estado IN (
            'REGISTRADA', 'ASIGNADA', 'PENDIENTE_CITA', 'EN_ATENCION', 'CERRADA', 'REABIERTA'
        )),
    prioridad NVARCHAR(20) NOT NULL DEFAULT 'MEDIA'
        CONSTRAINT chk_solicitud_prioridad CHECK (prioridad IN ('BAJA', 'MEDIA', 'ALTA', 'URGENTE')),
    resultado_atencion NVARCHAR(MAX) NULL,
    observaciones_cierre NVARCHAR(MAX) NULL,
    fecha_registro DATETIME2 NOT NULL DEFAULT GETDATE(),
    fecha_cierre DATETIME2 NULL,
    CONSTRAINT chk_solicitud_cierre CHECK (
        (estado <> 'CERRADA')
        OR (resultado_atencion IS NOT NULL AND fecha_cierre IS NOT NULL AND fecha_cierre >= fecha_registro)
    ),
    CONSTRAINT fk_solicitud_estudiante FOREIGN KEY (id_estudiante)
        REFERENCES estudiante(id_estudiante),
    CONSTRAINT fk_solicitud_categoria FOREIGN KEY (id_categoria)
        REFERENCES categoria_solicitud(id_categoria),
    CONSTRAINT fk_solicitud_responsable FOREIGN KEY (id_responsable)
        REFERENCES usuario(id_usuario)
);
GO

CREATE INDEX idx_solicitud_estudiante_estado
    ON solicitud (id_estudiante, estado, fecha_registro);
GO

CREATE INDEX idx_solicitud_responsable_estado
    ON solicitud (id_responsable, estado);
GO

-- Citas de Atención (Prevención de solapamiento por responsable - RN-04)
CREATE TABLE cita (
    id_cita INT IDENTITY(1,1) PRIMARY KEY,
    id_solicitud INT NOT NULL,
    id_responsable INT NOT NULL,
    fecha_cita DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    modalidad NVARCHAR(20) NOT NULL DEFAULT 'PRESENCIAL'
        CONSTRAINT chk_cita_modalidad CHECK (modalidad IN ('PRESENCIAL', 'VIRTUAL')),
    lugar_o_enlace NVARCHAR(255) NOT NULL,
    estado NVARCHAR(20) NOT NULL DEFAULT 'PROGRAMADA'
        CONSTRAINT chk_cita_estado CHECK (estado IN ('PROGRAMADA', 'REPROGRAMADA', 'COMPLETADA', 'CANCELADA')),
    motivo_cambio_cancelacion NVARCHAR(500) NULL,
    observaciones NVARCHAR(255) NULL,
    CONSTRAINT chk_cita_horario CHECK (hora_fin > hora_inicio),
    CONSTRAINT chk_cita_motivo_cancelacion CHECK (
        (estado <> 'CANCELADA') OR (motivo_cambio_cancelacion IS NOT NULL AND LEN(LTRIM(RTRIM(motivo_cambio_cancelacion))) > 0)
    ),
    CONSTRAINT fk_cita_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud(id_solicitud),
    CONSTRAINT fk_cita_responsable FOREIGN KEY (id_responsable)
        REFERENCES usuario(id_usuario)
);
GO

CREATE INDEX idx_cita_responsable_fecha
    ON cita (id_responsable, fecha_cita, hora_inicio, hora_fin)
    INCLUDE (estado, id_solicitud);
GO

-- Bitácora / Historial de Solicitudes (RN-05 y RN-06)
CREATE TABLE historial_solicitud (
    id_historial INT IDENTITY(1,1) PRIMARY KEY,
    id_solicitud INT NOT NULL,
    id_usuario_accion INT NULL,
    tipo_evento NVARCHAR(40) NOT NULL
        CONSTRAINT chk_historial_evento CHECK (tipo_evento IN (
            'CREACION', 'ASIGNACION', 'REASIGNACION', 'CAMBIO_ESTADO',
            'CITA_PROGRAMADA', 'CITA_REPROGRAMADA', 'CITA_CANCELADA', 'CITA_COMPLETADA',
            'CIERRE', 'REAPERTURA_AUTORIZADA'
        )),
    estado_anterior NVARCHAR(30) NULL,
    estado_nuevo NVARCHAR(30) NOT NULL,
    detalle NVARCHAR(MAX) NOT NULL,
    fecha_evento DATETIME2 NOT NULL DEFAULT GETDATE(),
    CONSTRAINT chk_historial_detalle CHECK (LEN(LTRIM(RTRIM(detalle))) > 0),
    CONSTRAINT fk_historial_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud(id_solicitud),
    CONSTRAINT fk_historial_usuario FOREIGN KEY (id_usuario_accion)
        REFERENCES usuario(id_usuario)
);
GO

CREATE INDEX idx_historial_solicitud_fecha
    ON historial_solicitud (id_solicitud, fecha_evento);
GO

-- Registro de Notificaciones (Integración con Servicio Externo - RF-10)
CREATE TABLE notificacion (
    id_notificacion INT IDENTITY(1,1) PRIMARY KEY,
    id_solicitud INT NOT NULL,
    destinatario_correo NVARCHAR(150) NOT NULL,
    canal NVARCHAR(20) NOT NULL DEFAULT 'CORREO'
        CONSTRAINT chk_notificacion_canal CHECK (canal IN ('CORREO', 'PORTAL', 'SMS')),
    tipo_notificacion NVARCHAR(50) NOT NULL,
    mensaje NVARCHAR(MAX) NOT NULL,
    estado_envio NVARCHAR(20) NOT NULL DEFAULT 'PENDIENTE'
        CONSTRAINT chk_notificacion_estado CHECK (estado_envio IN ('PENDIENTE', 'ENVIADA', 'FALLIDA')),
    fecha_creacion DATETIME2 NOT NULL DEFAULT GETDATE(),
    fecha_envio DATETIME2 NULL,
    CONSTRAINT chk_notificacion_envio CHECK (
        (estado_envio <> 'ENVIADA') OR (fecha_envio IS NOT NULL)
    ),
    CONSTRAINT fk_notificacion_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES solicitud(id_solicitud)
);
GO

CREATE INDEX idx_notificacion_solicitud_fecha
    ON notificacion (id_solicitud, fecha_creacion);
GO
