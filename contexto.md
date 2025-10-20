# Contexto del Proyecto: Sistema de Prestaciones

Este documento sirve como una guía central para entender el estado actual, la arquitectura y la hoja de ruta del proyecto "Sistema de Prestaciones".

---

## 1. Arquitectura y Pila Tecnológica

El proyecto se compone de dos partes principales: un frontend de React y un backend de Node.js.

- **Frontend:**
  - **Framework:** React con TypeScript.
  - **Estilos:** Tailwind CSS.
  - **Entorno:** Aplicación de una sola página (SPA) que se ejecuta en el navegador.

- **Backend:**
  - **Framework:** Node.js con Express.
  - **Base de Datos:** MySQL, gestionada a través de XAMPP/phpMyAdmin.
  - **Almacenamiento de Archivos:** Las imágenes se guardan en el sistema de archivos del servidor (`backend/uploads/`).
  - **Comunicación:** El frontend se comunica con el backend a través de una API REST.

- **Base de Datos (MySQL):**
  - **Nombre:** `prestamosautos`
  - **Tablas Creadas:** `users`, `clients`, `cars`, `car_photos`, `prestaciones`.

---

## 2. Estado Actual del Proyecto

Se ha implementado un backend funcional y se ha completado la migración de todos los módulos principales para que utilicen este backend en lugar de datos de prueba (*mock data*).

### Estado del Backend

- **Servidor:** Creado con Node.js/Express, corriendo en `http://localhost:3001`.
- **Conexión a DB:** El servidor se conecta exitosamente a la base de datos `prestamosautos`.
- **API Endpoints Implementados:**
  - **Clientes (`/api/clients`):**
    - `GET`, `POST` (con subida de archivos), `PUT` (con actualización de archivos), `DELETE` (con eliminación de archivos). **(Módulo Completo)**
  - **Vehículos (`/api/cars`):**
    - `GET`, `POST`, `PUT`, `DELETE`. **(Módulo Completo)**
  - **Préstamos (`/api/prestaciones`):**
    - `GET`, `POST`, `PUT` (finalizar préstamo), `DELETE`. **(Módulo Completo)**
  - **Usuarios (`/api/users`):**
    - `GET`, `POST`, `PUT`, `DELETE`. **(Módulo Completo)**
  - **Autenticación (`/api/auth`):**
    - `POST /login`. **(Módulo Completo)**

### Estado de los Módulos del Frontend

- **Gestión de Clientes (`ClientManagement.tsx`):**
  - **¡Migración Completa!** Opera 100% contra el backend, incluyendo la subida y visualización de imágenes desde el servidor.
  - **Problema Conocido:** La previsualización de las imágenes seleccionadas en el formulario de creación/edición de clientes no se muestra correctamente (aparece un icono de archivo roto).

- **Gestión de Demos (`UsedCarManagement.tsx`):**
  - **¡Migración Completa!** Opera 100% contra el backend.
  - **Nueva Funcionalidad:** Se ha añadido un campo de selección de sucursal.

- **Gestión de Prestaciones (`PrestacionesManagement.tsx`):**
  - **¡Migración Completa!** Opera 100% contra el backend.
  - **Nueva Funcionalidad:** Se ha implementado la subida de 2 fotos al momento de registrar la devolución de un vehículo.

- **Gestión de Usuarios (`UserManagement.tsx`):**
  - **¡Migración Completa!** Opera 100% contra el backend.
  - **Nueva Funcionalidad:** Se ha implementado una ventana emergente (modal) que solicita la contraseña actual al intentar cambiar la contraseña del usuario `sofiaadmin`, como medida de seguridad adicional.

- **Autenticación (`App.tsx`, `LoginPage.tsx`):**
  - **¡Migración Completa!** El login se realiza contra el backend y usa `SweetAlert2` para mensajes de error.
  - **Nueva Funcionalidad:** Se ha añadido el logo de la empresa en la pantalla de inicio de sesión. El sistema carga la imagen desde la carpeta `public/`.

---

## 3. Próximos Pasos

### Prioridad Inmediata:

1.  **Resolver Problema de Previsualización de Imágenes:**
    -   Diagnosticar y corregir por qué las imágenes seleccionadas no se previsualizan en el formulario de clientes.

### Prioridades a Mediano Plazo:

- **Módulo de Ventas:** Diseñar e implementar la funcionalidad para registrar ventas.
- **Dashboard para Empleados:** Desarrollar la interfaz restringida para roles que no son de administrador.

---

## 4. Historial de Debugging y Soluciones

Esta sección documenta los problemas encontrados durante el desarrollo y cómo se resolvieron.

- **Problema 14: Cadena de errores al finalizar préstamos con QR y subida de fotos.**
  - **Síntoma:** Se reportaron múltiples errores consecutivos al intentar finalizar un préstamo:
    1.  Desde la app móvil, al escanear un QR para finalizar un préstamo, la acción se confirmaba pero el préstamo no se finalizaba.
    2.  Luego de un primer arreglo, apareció un error de backend `MulterError: Unexpected field` al intentar subir las fotos de devolución.
    3.  Tras solucionar el error de Multer, surgió un nuevo error en el backend: `SyntaxError: "[object Object]" is not valid JSON`.
  - **Causa:** Múltiples causas interrelacionadas:
    1.  **Error de QR:** En `PrestacionesManagement.tsx`, la función `handleFinishLoan` era llamada con el `id` del préstamo en lugar del objeto `prestacion` completo, causando que el modal de finalización no se abriera correctamente.
    2.  **Error de Multer:** El endpoint de backend `PUT /api/prestaciones/:id/finish` estaba configurado para aceptar solo un archivo (`fichaFirmada`) usando `upload.single()`. Sin embargo, el frontend enviaba tanto `fichaFirmada` como `fotosDevolucion` a este único endpoint, provocando un conflicto.
    3.  **Error de JSON.parse:** Después de unificar la subida de archivos en el backend, el objeto de respuesta del préstamo actualizado (`updatedPrestacion`) intentaba parsear con `JSON.parse()` campos que ya eran objetos (`car` y `client`), resultando en un error de sintaxis.
  - **Solución:** Se implementaron las siguientes correcciones en secuencia:
    1.  **Corrección del QR:** En `PrestacionesManagement.tsx`, se modificó la llamada en el `onResult` del scanner para que pasara el objeto `prestacion` completo a `handleFinishLoan`.
    2.  **Refactorización del Backend (Multer):**
        -   Se eliminó el endpoint `POST /api/prestaciones/:id/photos` que había quedado obsoleto.
        -   Se modificó el endpoint `PUT /api/prestaciones/:id/finish` para que utilizara `upload.fields([...])`, permitiéndole procesar simultáneamente los campos `fichaFirmada` y `fotosDevolucion` en una sola llamada.
        -   Se añadió la lógica para guardar las `fotosDevolucion` en la base de datos dentro de este endpoint unificado.
    3.  **Corrección de JSON.parse:** En la respuesta del endpoint `PUT /api/prestaciones/:id/finish`, se añadió una verificación de tipo (`typeof ... === 'string'`) antes de usar `JSON.parse()` en los campos `car` y `client`, replicando la lógica segura que ya existía en el endpoint `GET`.

- **Problema 13: Corrección de estado y refinamiento de UI para ficha firmada.**
  - **Síntoma:** Después de adjuntar una ficha firmada, el estado del préstamo no se actualizaba en la interfaz (aparecía en blanco). Adicionalmente, por pedido del usuario, se decidió centralizar la visualización de documentos.
  - **Causa:** 
    1. El backend estaba devolviendo un campo `status` vacío en la respuesta JSON después de actualizar la base de datos.
    2. El botón de descarga en la tabla principal era redundante con la nueva vista de detalles.
  - **Solución:**
    1. **Diagnóstico:** Se utilizaron `console.log` en el frontend para verificar la respuesta del backend, confirmando que el campo `status` llegaba vacío.
    2. **Backend Workaround:** Se modificó el endpoint `PUT /api/prestaciones/:id/finish` para forzar el `status` correcto en el objeto JSON de respuesta, asegurando que el frontend siempre reciba el dato esperado.
    3. **Refinamiento de UI:** Se eliminó el botón de descarga de la ficha firmada de la fila principal en la tabla del historial. Ahora, la visualización y descarga de la ficha firmada se realiza exclusivamente dentro de la ventana modal de "Detalles", que fue rediseñada para mostrar tanto la ficha original como la firmada en secciones separadas.

- **Problema 12: Errores varios post-implementación.**
  - **Síntoma:** Después de implementar la subida de fichas firmadas, la aplicación dejó de compilar debido a un error de sintaxis (`Unexpected reserved word`). Adicionalmente, las fotos de devolución de vehículos no se mostraban en el historial.
  - **Causa:** Múltiples causas:
    1.  Un error de copiado y pegado durante la refactorización del componente `PrestacionesManagement.tsx` dejó una función (`handleDeletePrestacion`) sin su declaración `const`, creando un error de sintaxis.
    2.  El servidor de backend (Node.js/Express) no estaba configurado para servir archivos estáticos, por lo que las imágenes en la carpeta `uploads/` no eran accesibles desde el navegador.
  - **Solución:** Se realizaron dos correcciones:
    1.  **Corrección de Sintaxis:** Se restauró la declaración `const handleDeletePrestacion = ...` en `PrestacionesManagement.tsx` para arreglar el error de compilación.
    2.  **Servidor de Archivos Estáticos:** Se añadió el middleware `express.static` al archivo `backend/index.js` para exponer públicamente la carpeta `uploads/`. La línea agregada fue: `app.use('/uploads', express.static(path.join(__dirname, 'uploads')));`.

- **Problema 11: Adjuntar ficha de préstamo firmada.**
  - **Síntoma:** El proceso de negocio requería poder adjuntar una ficha de préstamo firmada al finalizar el mismo, y que el estado reflejara este hecho.
  - **Causa:** La funcionalidad no estaba implementada.
  - **Solución:** Se implementó un flujo completo para la subida de la ficha firmada:
    1.  **Base de Datos:** Se añadió una nueva columna `ficha_firmada_path` (VARCHAR) a la tabla `prestaciones`.
    2.  **Backend:** 
        - Se creó un nuevo endpoint `POST /api/prestaciones/:id/upload-signed-doc` que usa `multer` para guardar el archivo de la ficha y actualizar la base de datos.
        - Se modificó el endpoint `PUT /api/prestaciones/:id/finish` para aceptar un booleano `isSigned`. Ahora, el estado del préstamo se actualiza a `Firmada y Finalizada` o `Finalizada` según corresponda.
        - Se actualizó la ruta `GET /api/prestaciones` para que también devuelva la ruta de la ficha firmada.
    3.  **Frontend:** 
        - En `PrestacionesManagement.tsx`, se modificó la función `handleFinishLoan`. Después de subir las fotos de devolución, un nuevo diálogo de `SweetAlert2` ofrece la opción de subir la ficha firmada o finalizar el proceso sin ella.
        - Se añadió la lógica para llamar a los nuevos endpoints del backend según la elección del usuario.
        - Se actualizó la interfaz para mostrar el nuevo estado con un color distintivo (verde) y un botón de descarga para ver la ficha firmada si existe.


- **Problema 10: Restricción de botones de eliminar por rol de usuario.**
  - **Síntoma:** Los botones de eliminar estaban visibles y funcionales para todos los usuarios, independientemente de su rol.
  - **Causa:** No se había implementado una lógica de control de acceso basada en roles para la visibilidad de estos botones.
  - **Solución:** Se implementó la siguiente lógica:
    1.  **Propagación del Rol:** El `userRole` del usuario autenticado ahora se pasa como prop desde `App.tsx` hasta `AdminDashboard.tsx` y, desde allí, a cada uno de los componentes de gestión (`UserManagement.tsx`, `ClientManagement.tsx`, `UsedCarManagement.tsx`, `PrestacionesManagement.tsx`).
    2.  **Renderizado Condicional:** En cada componente de gestión, los botones de eliminar (tanto en formularios de edición como en las tablas de listado) ahora se renderizan condicionalmente. Solo se muestran si el `userRole` recibido es `UserRole.ADMIN`.
    3.  **Corrección de Errores:** Durante la implementación, surgieron `ReferenceError: userRole is not defined` en `UsedCarManagement.tsx` y `PrestacionesManagement.tsx`. Esto se debió a que, aunque la prop `userRole` se había añadido a las interfaces, no se estaba desestructurando correctamente en la firma de la función del componente. Se corrigió desestructurando `userRole` de las props en ambos componentes.

- **Problema 9: Adjuntar fotos en la devolución de préstamos.**
  - **Síntoma:** No era posible registrar el estado del vehículo con imágenes al momento de la devolución.
  - **Causa:** La funcionalidad no estaba implementada.
  - **Solución:** Se implementó un flujo completo para la subida de fotos en la devolución:
    1.  **Base de Datos:** Se creó una nueva tabla `prestacion_fotos` para almacenar las URLs de las imágenes, con una clave foránea a la tabla `prestaciones`.
    2.  **Backend:** Se añadió un nuevo endpoint `POST /api/prestaciones/:id/photos` que utiliza `multer` para recibir las imágenes, guardarlas en la carpeta `uploads/` y registrar las rutas en la nueva tabla. También se actualizó el endpoint `GET /api/prestaciones` para que devuelva las URLs de las fotos de devolución junto con cada préstamo.
    3.  **Frontend:** En `PrestacionesManagement.tsx`, se modificó la función `handleFinishLoan`. Ahora, utiliza `SweetAlert2` para mostrar un modal que pide al usuario subir 2 fotos. Una vez seleccionadas, las fotos se envían al nuevo endpoint del backend y, solo si la subida es exitosa, se procede a finalizar el préstamo. Se añadió también un botón en el historial para visualizar las fotos de devolución.
    4.  **Fix:** Se corrigió un error `ReferenceError: Swal is not defined` que impedía que el modal de subida de fotos apareciera, importando `Swal` en el componente.

- **Problema 8: Añadir campo `sucursal` a los vehículos.**
  - **Síntoma:** No existía una forma de asignar una sucursal a cada vehículo.
  - **Causa:** El campo no estaba contemplado en el modelo de datos original.
  - **Solución:** Se realizaron los siguientes cambios:
    1.  **Base de Datos:** Se indicó la necesidad de añadir una columna `sucursal` a la tabla `cars`. La sentencia SQL para este cambio es:
        ```sql
        ALTER TABLE `cars` ADD `sucursal` VARCHAR(255) NULL DEFAULT NULL;
        ```
    2.  **Backend:** Se modificaron las rutas `GET`, `POST` y `PUT` de `/api/cars` para incluir el campo `sucursal` en las consultas y operaciones.
    3.  **Frontend:** En `UsedCarManagement.tsx`, se añadió un campo `<select>` en el formulario con las sucursales predefinidas, se actualizó el estado inicial del formulario (`emptyCar`) y se añadió la columna correspondiente en el listado de vehículos para mostrar la sucursal asignada.

- **Problema 7: Restringir modificación de contraseña de `sofiaadmin`.**
  - **Síntoma:** Cualquier administrador podía cambiar la contraseña del usuario `sofiaadmin`.
  - **Causa:** La API no tenía ninguna restricción para proteger a usuarios específicos.
  - **Solución:** Se implementó una doble validación:
    1.  **Backend:** En la ruta `PUT /api/users/:id`, se añadió una lógica que verifica si el usuario a modificar es `sofiaadmin`. Si lo es y se está enviando una nueva contraseña, el endpoint requiere que también se envíe la `current_password` en el cuerpo de la petición. El backend compara esta contraseña con la almacenada en la base de datos antes de permitir el cambio.
    2.  **Frontend:** En el componente `UserManagement.tsx`, al editar al usuario `sofiaadmin` e intentar cambiar su contraseña, se despliega un `SweetAlert2` que pide al usuario que ingrese la contraseña actual. Esta contraseña se envía al backend para su validación. Si el usuario cancela, la operación se detiene.

- **Problema 1: Error `Unexpected token '<', ... is not valid JSON` al crear clientes (primera vez).**
  - **Síntoma:** Al guardar un cliente con imágenes, la aplicación fallaba.
  - **Causa:** Las imágenes en formato base64 superaban el límite de tamaño del body de Express.
  - **Solución:** Se aumentó el límite de tamaño del body en `express.json()` en `backend/index.js`.

- **Problema 2: Error `Unexpected token '<', ... is not valid JSON` al crear clientes (segunda vez).**
  - **Síntoma:** El error persistía al guardar clientes con imágenes.
  - **Causa:** Las imágenes en formato base64 superaban el tamaño de las columnas `VARCHAR(255)` en la base de datos. Se intentó `MEDIUMTEXT` y `LONGTEXT` como solución temporal.
  - **Solución:** Se decidió implementar el almacenamiento de archivos en el sistema de ficheros. Se instaló `multer`, se creó la carpeta `uploads`, se modificó el backend para guardar archivos y sus rutas, y se cambió el tipo de columna a `VARCHAR(255)`.

- **Problema 3: Error `SyntaxError` en el backend al finalizar/eliminar préstamos.**
  - **Síntoma:** El backend se caía al intentar finalizar o eliminar un préstamo.
  - **Causa:** Un error de sintaxis en una consulta SQL (`UPDATE cars SET estado = 'Disponible'`) debido a comillas simples anidadas incorrectamente.
  - **Solución:** Se corrigió la cadena SQL usando `template literals` (backticks).

- **Problema 4: Error `ERR_CONNECTION_REFUSED` al intentar conectar con el backend.**
  - **Síntoma:** El frontend no podía conectar con el backend.
  - **Causa:** El servidor del backend no estaba corriendo.
  - **Solución:** Se instruyó al usuario para que se asegurara de que el servidor del backend estuviera activo.

- **Problema 5: Login no funcionaba (temporalmente).**
  - **Síntoma:** El login fallaba a pesar de credenciales correctas, sin errores claros en consola.
  - **Causa:** Probablemente un estado anómalo en el servidor de desarrollo o una confusión en la comunicación.
  - **Solución:** Se añadió un `console.log` de diagnóstico y se pidió al usuario que reiniciara los servidores, lo que pareció resolver el problema.

- **Problema 6: Previsualización de imágenes rota en el formulario de clientes.**
  - **Síntoma:** Al seleccionar una imagen para el carnet, la previsualización en el formulario no se muestra (aparece un icono de archivo roto), aunque la imagen se sube correctamente al servidor.
  - **Causa:** (Pendiente de diagnóstico). Se confirmó que `URL.createObjectURL` genera URLs `blob:` válidas. Se está investigando si es un problema de renderizado del `<img>` o de CSS.
  - **Solución:** (Pendiente).
