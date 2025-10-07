# Documentación del Proyecto: Sistema de Préstamos v2.0

## 1. Resumen del Proyecto

Este proyecto es una aplicación web diseñada para la gestión de un sistema de préstamos de vehículos, probablemente para un concesionario de automóviles. La aplicación permite a los usuarios administrar el inventario de vehículos, gestionar clientes, registrar préstamos de vehículos y administrar los usuarios del sistema.

## 2. Arquitectura y Tecnologías

*   **Frontend:** React con TypeScript.
*   **Build Tool:** Vite.
*   **Estilos:** Tailwind CSS.
*   **Dependencias Clave para Funcionalidades:**
    *   `xlsx`: Para la generación de reportes en formato Excel.
    *   `jspdf` y `html2canvas`: Para la creación de fichas de préstamo en formato PDF.
    *   `@yudiel/react-qr-scanner`: Para la funcionalidad de escaneo de códigos QR.
*   **Estado de la Aplicación:** La aplicación se conecta a un backend funcional construido en Node.js/Express y una base de datos MySQL.

## 3. Estructura de Archivos y Componentes

El proyecto sigue una estructura de componentes de React, con los componentes principales ubicados en la carpeta `src/components`.

*   `App.tsx`: El componente raíz que maneja la lógica de autenticación y enrutamiento principal.
*   `LoginPage.tsx`: Formulario de inicio de sesión que se comunica con el backend.
*   `AdminDashboard.tsx`: El panel principal para el administrador.
*   `UsedCarManagement.tsx`: Componente para la gestión de vehículos.
*   `PrestamosManagement.tsx`: Componente para la gestión de préstamos de vehículos, ahora con funcionalidades avanzadas.
*   `ClientManagement.tsx`: Componente para la gestión de la información de los clientes.
*   `UserManagement.tsx`: Componente para la gestión de usuarios y roles del sistema.
*   `types.ts`: Define los tipos de datos utilizados en la aplicación.
*   `components/icons/`: Contiene una colección de componentes de iconos SVG.

## 4. Funcionalidades Implementadas

### 4.1. Autenticación y Roles

*   Sistema de inicio de sesión contra el backend con dos roles de usuario: `ADMIN` y `EMPLOYEE`.
*   Actualmente, solo el rol de `ADMIN` tiene una vista de panel implementada.

### 4.2. Gestión de Vehículos (`UsedCarManagement`)

*   **CRUD de vehículos:** Permite crear, leer, actualizar y eliminar vehículos del inventario. Los botones de eliminar solo son visibles y funcionales para usuarios con rol de `ADMIN`.
*   **Detalles del vehículo:** Campos completos para el registro de cada unidad, incluyendo la sucursal.
*   **Gestión de fotos:** Permite subir y visualizar fotos por vehículo.
*   **Historial de cambios:** Mantiene un registro de las acciones realizadas.

**Nota sobre la base de datos:** Para el correcto funcionamiento del campo `sucursal`, es necesario añadir la columna a la tabla `cars` con la siguiente sentencia SQL:
```sql
ALTER TABLE `cars` ADD `sucursal` VARCHAR(255) NULL DEFAULT NULL;
```

### 4.3. Gestión de Clientes (`ClientManagement`)

*   **CRUD de clientes:** Permite crear, leer, actualizar y eliminar clientes. Los botones de eliminar solo son visibles y funcionales para usuarios con rol de `ADMIN`.
*   **Detalles del cliente:** Campos completos para el registro de cada cliente.
*   **Historial de actividad:** Registra las acciones realizadas sobre los clientes.

### 4.4. Gestión de Préstamos (`PrestamosManagement`) - ¡Mejorado en v2.0!

*   **Creación y Finalización de Préstamos:** Flujo completo para generar un nuevo préstamo y registrar su devolución.
*   **Fotos en Devolución:** Al finalizar un préstamo, el sistema solicita al usuario que suba 2 fotos del estado del vehículo. Estas fotos se almacenan y se pueden consultar en el historial.
*   **Ficha de Préstamo Firmada:** Después de subir las fotos de devolución, el sistema ofrece la opción de adjuntar la ficha de préstamo firmada (en formato PDF o imagen). 
    *   Si se adjunta, el estado del préstamo cambia a `Firmada y Finalizada`.
    *   Si no se adjunta, el estado cambia a `Finalizada`.
    *   Un nuevo botón de descarga aparece en el historial para visualizar la ficha firmada en cualquier momento.
*   **Eliminación de Préstamos:** Los botones para eliminar registros de préstamos solo son visibles y funcionales para usuarios con rol de `ADMIN`.
*   **Generación de Reportes:**
    *   Se ha añadido un botón "Generar Reporte" que abre un modal con filtros.
    *   Permite filtrar el historial de préstamos por rango de fechas, vehículo específico o cliente específico.
    *   Muestra un resumen estadístico en pantalla (total de préstamos, activos, finalizados, etc.).
*   **Exportación a Excel:**
    *   Desde el modal de reporte, se pueden exportar los datos filtrados a un archivo Excel (`.xlsx`).
    -   El archivo contiene dos hojas: un resumen con las estadísticas y los filtros aplicados, y otra con los datos en crudo.
*   **Descarga de Ficha en PDF:**
    *   El botón de descarga en cada fila del historial ha sido modificado.
    *   Ahora genera y descarga un archivo PDF con la ficha del préstamo, utilizando un diseño profesional para facilitar su archivo o envío.
*   **Integración con Códigos QR:** Se integra con el sistema de códigos QR para una gestión de préstamos más ágil (ver sección 4.6).

### 4.5. Gestión de Usuarios (`UserManagement`)

*   **CRUD de usuarios:** Permite crear, leer, actualizar y eliminar usuarios del sistema.
*   **Asignación de roles:** Permite asignar los roles de `ADMIN` o `EMPLOYEE` a los usuarios.
*   **Seguridad Mejorada:** Se ha implementado una restricción de seguridad para el usuario `sofiaadmin`. Solo `sofiaadmin` puede cambiar su propia contraseña, y para hacerlo, el sistema le solicitará que ingrese su contraseña actual como medida de confirmación. Además, los botones de eliminar usuarios solo son visibles y funcionales para usuarios con rol de `ADMIN`.

### 4.6. Sistema de Códigos QR (¡Nuevo!)

Se ha implementado un sistema integral de códigos QR para agilizar la identificación de vehículos y la gestión de préstamos.

*   **Generación Automática:** Al registrar un nuevo vehículo en `Gestión de Demos`, el sistema genera automáticamente un código QR único que contiene el ID del vehículo.
*   **Visualización e Impresión:** En la misma pantalla de `Gestión de Demos`, cada vehículo muestra su código QR, el cual puede ser impreso para adherirlo físicamente a la unidad.
*   **Escaneo Inteligente para Préstamos:** En la pantalla de `Gestión de Préstamos`, la funcionalidad de escaneo ha sido mejorada para ser más intuitiva:
    *   Al escanear el QR de un vehículo **disponible**, el sistema abre directamente el formulario para generar un nuevo préstamo para ese auto.
    *   Al escanear el QR de un vehículo que ya se encuentra **prestado**, el sistema detecta el préstamo activo, muestra los detalles (como el cliente asociado) y ofrece iniciar el proceso de finalización (devolución). Esto funciona sin importar si se usó el botón "Escanear QR" o "Finalizar con QR", simplificando la operatoria para el usuario.

## 5. Próximos Pasos y Mejoras Potenciales

*   **Desarrollar la vista de empleado:** Crear el panel y las funcionalidades para el rol de `EMPLOYEE`.
*   **Mejorar la autenticación:** Implementar un sistema de autenticación más robusto con tokens (JWT).
*   **Añadir más funcionalidades:** Como reportes gráficos, notificaciones, etc.
*   **Refinar la UI/UX:** Mejorar la experiencia de usuario y añadir más interactividad.

## 6. Cambios Notables y Corrección de Errores (v2.0)

*   **Corrección de Fechas Inválidas:** Se solucionó un error visual en el historial de préstamos donde las fechas se mostraban como `Invalid Date`. El problema se debía a un manejo incorrecto de los formatos de fecha provenientes del backend y fue corregido ajustando el parseo en el frontend.
*   **Actualización de Paleta de Colores:** Se ha actualizado la paleta de colores de la aplicación para alinearse con la identidad de marca de Volkswagen.
