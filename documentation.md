# Documentación del Proyecto: Sistema de Préstamos v2.1

## 1. Resumen del Proyecto

Este proyecto es una aplicación web diseñada para la gestión de un sistema de préstamos de vehículos, probablemente para un concesionario de automóviles. La aplicación permite a los usuarios administrar el inventario de vehículos, gestionar clientes, registrar préstamos de vehículos y administrar los usuarios del sistema.

## 2. Arquitectura y Tecnologías

*   **Frontend:** React con TypeScript.
*   **Build Tool:** Vite.
*   **Estilos:** Tailwind CSS.
*   **Dependencias Clave para Funcionalidades:**
    *   `xlsx`: Para la generación de reportes en formato Excel.
    *   `jspdf` y `html2canvas`: Para la creación de fichas de préstamo en formato PDF.
    *   `html5-qrcode`: Para la funcionalidad de escaneo de códigos QR.
*   **Backend:** Node.js con Express.
*   **Base de Datos:** MySQL.

## 3. Estructura de la Base de Datos

### Tabla `cars`
Para el correcto funcionamiento del campo `sucursal`, es necesario añadir la columna a la tabla `cars` con la siguiente sentencia SQL:
```sql
ALTER TABLE `cars` ADD `sucursal` VARCHAR(255) NULL DEFAULT NULL;
```
Para el correcto funcionamiento del sistema de QR, es necesario añadir la columna `qr_code_path`:
```sql
ALTER TABLE `cars` ADD `qr_code_path` VARCHAR(255) NULL DEFAULT NULL AFTER `sucursal`;
```

### Tabla `prestaciones` (¡Actualizada en v2.1!)
Para implementar la funcionalidad de checklist, la tabla `prestaciones` ha sido extendida con las siguientes columnas:
```sql
ALTER TABLE `prestaciones`
ADD `kilometraje_salida` INT NULL DEFAULT NULL,
ADD `combustible_salida` ENUM('1/4', '1/2', '3/4', 'Lleno') NULL DEFAULT NULL,
ADD `rueda_auxilio_salida` TINYINT(1) NULL DEFAULT NULL,
ADD `observaciones_salida` TEXT NULL DEFAULT NULL,
ADD `kilometraje_devolucion` INT NULL DEFAULT NULL,
ADD `combustible_devolucion` ENUM('1/4', '1/2', '3/4', 'Lleno') NULL DEFAULT NULL,
ADD `rueda_auxilio_devolucion` TINYINT(1) NULL DEFAULT NULL,
ADD `observaciones_devolucion` TEXT NULL DEFAULT NULL;
```

## 4. Funcionalidades Implementadas

### 4.1. Autenticación y Roles
*   Sistema de inicio de sesión contra el backend con roles de usuario.

### 4.2. Gestión de Vehículos (`UsedCarManagement`)
*   CRUD completo de vehículos.
*   Gestión de fotos por vehículo.
*   Historial de cambios.

### 4.3. Gestión de Clientes (`ClientManagement`)
*   CRUD completo de clientes.
*   Historial de actividad.

### 4.4. Gestión de Préstamos (`PrestamosManagement`)
*   **Flujo de Préstamos:** Creación y finalización de préstamos asociando vehículos y clientes.
*   **Generación de Reportes:** Creación de reportes en Excel con filtros y estadísticas.
*   **Exportación a PDF:** Descarga de la ficha de préstamo en formato PDF.

### 4.5. Gestión de Usuarios (`UserManagement`)
*   CRUD completo de usuarios y asignación de roles.
*   Seguridad mejorada para el usuario `sofiaadmin`.

### 4.6. Sistema de Códigos QR
*   **Generación Automática:** Al registrar un nuevo vehículo, se genera un QR único.
*   **Visualización e Impresión:** El QR se puede imprimir para adherirlo a la unidad.
*   **Escaneo Inteligente:** Escanear el QR de un auto disponible inicia un préstamo. Escanear el de un auto prestado inicia la devolución.

### 4.7. Checklist de Estado de Vehículos en Préstamos (¡Nuevo en v2.1!)
Se ha implementado un sistema de checklist para registrar el estado del vehículo al momento de la entrega y de la devolución.

*   **Nuevos Campos Registrados:**
    *   **Kilometraje** (salida y devolución).
    *   **Nivel de Combustible** (1/4, 1/2, 3/4, Lleno).
    *   **Presencia de Rueda de Auxilio** (Sí/No).
    *   **Observaciones** (campo de texto libre).

*   **Proceso de Creación de Préstamo:**
    *   Al generar un nuevo préstamo, el formulario ahora incluye una sección "Checklist de Salida" para registrar el estado inicial del vehículo.
    *   El campo de kilometraje se rellena automáticamente con el kilometraje actual del auto, pero puede ser modificado.

*   **Proceso de Finalización de Préstamo:**
    *   El flujo de finalización ha sido rediseñado. En lugar de múltiples alertas, ahora se abre un único modal.
    *   Este modal muestra la información del checklist de salida (como solo lectura) y presenta un formulario para completar el checklist de devolución.
    *   También integra la subida de fotos de devolución y la ficha firmada en el mismo lugar.

*   **Visualización:**
    *   La vista de "Detalles del Préstamo" ha sido actualizada para mostrar una tabla comparativa con el estado de salida y el de devolución, facilitando la revisión de cualquier discrepancia.

## 5. API Endpoints (Detalles)

### POST /api/prestaciones
Para crear un nuevo préstamo, el body de la petición ahora debe incluir los campos del checklist de salida:
```json
{
  "carId": 1,
  "clientId": 1,
  "loanDate": "2025-10-15",
  "gestionadoPor": "Nombre Gestor",
  "autorizadoPor": "Nombre Autorizador",
  "kilometraje_salida": 15000,
  "combustible_salida": "Lleno",
  "rueda_auxilio_salida": true,
  "observaciones_salida": "El vehículo tiene un pequeño rayón en la puerta del conductor."
}
```

### PUT /api/prestaciones/:id/finish
Para finalizar un préstamo, el body de la petición (en formato `multipart/form-data`) ahora acepta los campos del checklist de devolución:
*   `kilometraje_devolucion` (number)
*   `combustible_devolucion` (string: '1/4', '1/2', etc.)
*   `rueda_auxilio_devolucion` (boolean)
*   `observaciones_devolucion` (string)
*   `fotosDevolucion` (File[])
*   `fichaFirmada` (File)

## 6. Próximos Pasos y Mejoras Potenciales

*   **Desarrollar la vista de empleado.**
*   **Implementar un sistema de enrutamiento** con `react-router-dom` para mejorar la navegación.
*   **Añadir más funcionalidades:** Como reportes gráficos, notificaciones, etc.