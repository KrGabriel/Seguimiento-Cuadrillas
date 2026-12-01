# Manual de usuario — Cuadrillas OS

**Versión:** 1.0
**Tipo de aplicación:** plataforma web de gestión de cuadrillas, seguimiento de desempeño técnico y trazabilidad de equipos.

---

## Contenido

1. [Qué es Cuadrillas OS](#1-qué-es-cuadrillas-os)
2. [Requisitos y acceso](#2-requisitos-y-acceso)
3. [Roles y permisos](#3-roles-y-permisos)
4. [Navegación general](#4-navegación-general)
5. [Dashboard](#5-dashboard)
6. [Carga diaria](#6-carga-diaria)
7. [Técnicos](#7-técnicos)
8. [Cuadrillas](#8-cuadrillas)
9. [Incumplimientos](#9-incumplimientos)
10. [Control operativo](#10-control-operativo)
11. [Informes](#11-informes)
12. [Usuarios y roles](#12-usuarios-y-roles)
13. [Auditoría](#13-auditoría)
14. [Evidencias adjuntas](#14-evidencias-adjuntas)
15. [Exportaciones CSV y PDF](#15-exportaciones-csv-y-pdf)
16. [Reglas de negocio y validaciones](#16-reglas-de-negocio-y-validaciones)
17. [Aplicación instalable (PWA) y modo sin conexión](#17-aplicación-instalable-pwa-y-modo-sin-conexión)
18. [Modo demostración](#18-modo-demostración)
19. [Flujo de trabajo recomendado](#19-flujo-de-trabajo-recomendado)
20. [Preguntas frecuentes y solución de problemas](#20-preguntas-frecuentes-y-solución-de-problemas)
21. [Glosario](#21-glosario)
22. [Anexo: fórmulas de los indicadores](#22-anexo-fórmulas-de-los-indicadores)

---

## 1. Qué es Cuadrillas OS

Cuadrillas OS centraliza la operación diaria de las cuadrillas técnicas en una sola plataforma. Permite:

- Registrar el **parte diario** de cada técnico: trabajos realizados y evaluación de actitud.
- Documentar **incumplimientos** con gravedad y evidencia.
- Registrar el **control operativo** diario por cuadrilla: órdenes, reclamos, materiales y estado del vehículo.
- Mantener la **trazabilidad de equipos** recuperados (número de serie, estado y destino).
- Consultar **indicadores, comparativos y alertas** en el dashboard.
- Generar **informes descargables en PDF y CSV**.
- Administrar **usuarios, roles y auditoría** de cambios.

La información histórica conserva siempre el técnico y la cuadrilla con los que se registró cada evento, aunque después el técnico sea reasignado.

---

## 2. Requisitos y acceso

### 2.1 Requisitos

- Navegador web actualizado (Chrome, Edge, Firefox o Safari).
- Conexión a internet para consultar y guardar información.
- Un usuario habilitado por un administrador.
- En móvil o tablet funciona con diseño adaptable; se puede instalar como aplicación (ver sección 17).

### 2.2 Iniciar sesión

1. Abre la dirección de la aplicación.
2. Ingresa tu **correo electrónico** y **contraseña**.
3. Pulsa **Iniciar sesión**.
4. Si las credenciales son correctas, entrarás al **Dashboard**.

Si el correo o la contraseña no coinciden, verás el mensaje "Credenciales inválidas. Verifica tu correo y contraseña."

### 2.3 Recuperar la contraseña

1. En la pantalla de acceso pulsa **¿Olvidaste tu contraseña?**.
2. Escribe tu correo y pulsa **Enviar enlace**.
3. Revisa tu bandeja de entrada y abre el enlace recibido.
4. En la pantalla **Nueva contraseña**, define una contraseña de **mínimo 8 caracteres** y confírmala.
5. Pulsa **Guardar contraseña** e ingresa con la nueva clave.

Notas:

- El envío de correos requiere que el administrador haya configurado el servicio SMTP en Supabase.
- Si el enlace expiró, solicita uno nuevo desde **Recuperar acceso**.
- Por seguridad, el sistema no indica si un correo está o no registrado.

### 2.4 Cerrar sesión

En la parte inferior del menú lateral, junto a tu nombre y rol, pulsa el icono de **salir** (flecha de salida).

---

## 3. Roles y permisos

La aplicación maneja dos roles:

| Rol | Descripción | Acceso a Administración |
| --- | --- | --- |
| **Administrador** | Gestiona la operación y además los accesos del sistema. | Sí: **Usuarios y roles** y **Auditoría** |
| **Supervisor** | Opera y consulta la información de cuadrillas, técnicos e informes. | No |

- El grupo **Administración** del menú solo aparece para usuarios con rol Administrador.
- La página **Usuarios y roles** muestra "Acceso restringido" a quien no sea Administrador.
- Todas las rutas internas exigen sesión iniciada; si la sesión vence, serás redirigido al acceso.
- Por defecto, cuando un administrador invita a una persona, esta ingresa como **Supervisor** salvo que se le asigne otro rol.

---

## 4. Navegación general

### 4.1 Menú lateral

El menú está organizado en tres grupos:

**Panel**
- Dashboard

**Operación**
- Carga diaria
- Técnicos
- Cuadrillas
- Incumplimientos
- Control operativo

**Informes**
- Desempeño técnico
- Cuadrillas
- Equipos

**Administración** (solo Administrador)
- Usuarios y roles
- Auditoría

En pantallas pequeñas el menú se abre con el botón de tres líneas de la barra superior.

### 4.2 Barra superior

Muestra la sección actual y el estado de la conexión:

- **Supabase conectado** (punto verde): los cambios se guardan.
- **Datos de demostración · conecta Supabase** (amarillo): modo demostración activo; los cambios no se guardan.

### 4.3 Elementos comunes

- **Filtros:** formularios con **Desde**, **Hasta** y selectores según la pantalla. Pulsa **Filtrar** para aplicar y **Limpiar** para reiniciar.
- **Tablas ordenables:** haz clic en el encabezado de una columna para ordenar ascendente o descendente.
- **Enlaces en tablas:** el texto resaltado abre el detalle o el formulario de edición del registro.
- **Paginación:** flechas y números al pie de las tablas; indica el rango visible y el total.
- **Página anterior/siguiente:** usa los controles de paginación, no el botón del navegador, para no perder los filtros.

---

## 5. Dashboard

Es la vista ejecutiva del desempeño operativo. Muestra por defecto el **mes actual** y permite cambiarlo con el selector de mes.

### 5.1 Indicadores principales

| Indicador | Qué muestra |
| --- | --- |
| **Instalaciones del mes** | Total de instalaciones registradas, con el detalle de reparaciones ejecutadas. |
| **Tareas finalizadas** | Porcentaje de trabajos cerrados sobre el total de tareas del período. |
| **Incumplimientos** | Eventos registrados en el mes. |
| **Equipos recuperados** | Movimientos de equipos del mes con su trazabilidad. |

### 5.2 Alertas operativas

Lista los puntos que requieren atención en los últimos 30 días:

- Incumplimientos **graves** registrados.
- Casos de **reincidencia** (mismo técnico repite el mismo tipo de falta).
- Cuadrillas activas con el **vehículo fuera de servicio** (Mantenimiento, Limpieza o Herramientas).
- **Órdenes pendientes acumuladas** (más de 15).
- Técnicos activos **sin parte diario** en los últimos 7 días.
- **Equipos dañados** recuperados.

Cada alerta es un enlace directo al listado relacionado. Si no hay alertas, se muestra "Sin alertas: la operación está al día."

### 5.3 Gráficos y resúmenes

- **Tendencia mensual** de instalaciones, reparaciones e incumplimientos de los últimos 6 meses.
- **Pulso operativo del mes:** órdenes asignadas, finalizadas, trabajos con reclamos, tasa de reclamos y cuadrillas activas.
- **Órdenes por cuadrilla:** barras de finalizadas frente a pendientes, con botón **PDF comparativo**.
- **Top técnicos por instalaciones** del mes, con número de días con parte.
- **Incumplimientos recientes** del mes con su gravedad.

### 5.4 Acciones rápidas

- **Ver** aplica el mes seleccionado.
- **Mes actual** vuelve al mes en curso.
- **Registrar carga diaria** lleva a los formularios de carga.

---

## 6. Carga diaria

La pantalla **Carga diaria** reúne los cuatro formularios de registro y una tabla con los últimos partes cargados.

### 6.1 Parte diario de técnico

Registra el rendimiento y la evaluación de actitud de un técnico en una jornada.

**Identificación del parte**
- **Fecha:** obligatoria y no puede ser futura.
- **Técnico:** solo se listan técnicos activos.
- **Cuadrilla del día:** se completa automáticamente según la cuadrilla actual del técnico, pero puede cambiarse si ese día cubrió otra zona. El registro conserva ambas referencias.

Nota: solo puede existir **un parte por técnico y fecha**. Si intentas duplicarlo, el sistema lo impide.

**Rendimiento técnico** (números enteros, no negativos)
- Instalaciones realizadas
- Reparaciones realizadas
- Bajas efectuadas
- Cambios de domicilio
- Trabajos pendientes

**Evaluación de actitud y conducta** (escala 1 a 5)
- Puntualidad
- Uniforme
- Responsabilidad
- Cumplimiento de tareas
- Compañerismo
- Comunicación con supervisión

Escala: 1 = Muy bajo, 2 = Bajo, 3 = Aceptable, 4 = Bueno, 5 = Excelente.

**Notas y observación del día:** texto libre hasta 1000 caracteres para eventos positivos o negativos relevantes.

Para guardar, pulsa **Guardar parte diario**. El formulario se limpia parcialmente para cargar el siguiente técnico. En el modo edición, usa **Guardar cambios** o **Eliminar** según corresponda.

### 6.2 Registro de incumplimientos

Documenta una falta con su contexto y evidencia.

- **Fecha:** obligatoria y no futura.
- **Técnico:** cualquier técnico registrado.
- **Cuadrilla:** se completa automáticamente y puede ajustarse.
- **Tipo de incumplimiento:** uno del listado oficial:
  - Falta de comunicación
  - Omisión de responsabilidad
  - Error operativo
  - Falta de previsión
  - Incumplimiento de procedimientos
  - Falta de seguimiento
  - Negligencia
  - Error administrativo
  - Falta de iniciativa
  - Error operativo reiterado
- **Gravedad:** Leve, Moderada o Grave.
- **Descripción / contexto:** detalle de lo ocurrido (hasta 1000 caracteres).
- **Evidencia (opcional):** imagen o PDF de hasta 5 MB.

Pulsa **Registrar incumplimiento** para guardar. El registro aparecerá también en el listado global de Incumplimientos.

### 6.3 Control operativo de cuadrilla

Registra el balance diario de una cuadrilla.

- **Fecha:** obligatoria y no futura.
- **Cuadrilla:** obligatoria. Solo puede existir **un control por cuadrilla y fecha**.
- **Estado del vehículo (check):** opcional. Opciones: Operativo, Mantenimiento, Limpieza, Herramientas, o "Sin novedad registrada". Al seleccionar un estado, este **se sincroniza automáticamente** con el estado del vehículo de la cuadrilla.
- **Órdenes asignadas**, **finalizadas** y **pendientes**: números enteros no negativos. Finalizadas y pendientes **no pueden superar** las asignadas.
- **Trabajos con reclamos**
- **Materiales utilizados**
- **Materiales recuperados**
- **Observaciones de seguridad:** novedades de EPP, herramientas, vehículo, etc.

Pulsa **Guardar control operativo**.

### 6.4 Recuperación de equipos

Registra el retiro de equipos de clientes y su destino.

- **Fecha de recuperación:** obligatoria y no futura.
- **Técnico:** el personal que realizó la recuperación.
- **Cuadrilla:** se completa automáticamente y puede ajustarse.
- **Cliente / abonado:** obligatorio.
- **Tipo de equipo:** ONU, Router, Decodificador, ONT, Módem u Otro.
- **Marca / modelo:** opcional.
- **Número de serie:** obligatorio y **único**; no se puede repetir en otro movimiento.
- **Estado de recepción:** Operativo, Dañado o Para revisión.
- **Destino del equipo:** Stock disponible, Laboratorio/Reparación o Baja definitiva.
- **Evidencia (opcional):** imagen o PDF hasta 5 MB.

Pulsa **Registrar equipo**. El equipo quedará disponible en el manifiesto de **Informes → Equipos**.

### 6.5 Últimos partes cargados

La tabla inferior muestra los últimos partes diarios con fecha, técnico, cuadrilla, instalaciones, reparaciones, pendientes y evaluación promedio. Haz clic en el técnico para editar o eliminar ese parte.

---

## 7. Técnicos

Gestiona el alta, edición, reasignación y baja del personal técnico.

### 7.1 Indicadores

- **Técnicos registrados:** total, incluidos inactivos.
- **Técnicos activos:** disponibles para asignación y para nuevos partes.
- **Activos sin cuadrilla:** requieren reasignación.

### 7.2 Filtros

- Búsqueda por **nombre o legajo**.
- **Cuadrilla** (incluye la opción "Sin asignar").
- **Estado**: activos e inactivos, solo activos o solo inactivos.

### 7.3 Tabla

Columnas: legajo, nombre completo, cuadrilla actual, fecha de ingreso, partes del mes y estado. El nombre es un enlace al formulario de edición.

### 7.4 Crear un técnico

1. Pulsa **Nuevo técnico**.
2. Completa:
   - **Nombre completo** (mínimo 3 caracteres).
   - **Legajo** (obligatorio y único).
   - **Cuadrilla actual** (opcional; solo cuadrillas activas).
   - **Fecha de ingreso**.
   - **Técnico activo** (marcado por defecto).
3. Pulsa **Crear técnico**.

### 7.5 Editar y reasignar

1. Abre el técnico desde la tabla.
2. Cambia los datos necesarios, incluida la **cuadrilla actual**.
3. Pulsa **Guardar cambios**.

La reasignación es inmediata. Los registros históricos mantienen la cuadrilla en la que operó el técnico cada día.

### 7.6 Dar de baja (baja lógica)

1. Abre el técnico.
2. Desmarca **Técnico activo**.
3. Confirma el aviso.
4. Guarda los cambios.

El técnico deja de aparecer en nuevas cargas diarias, pero conserva todo su historial.

### 7.7 Eliminar definitivamente

El botón de eliminación definitiva solo funciona si el técnico **no tiene historial** (partes, incumplimientos ni equipos). Si tiene registros, el sistema pedirá usar la baja lógica.

---

## 8. Cuadrillas

Gestiona las cuadrillas y el estado de sus vehículos.

### 8.1 Indicadores

- **Cuadrillas activas** sobre el total.
- **Requieren atención de vehículo:** en Mantenimiento o Herramientas.
- **Cumplimiento promedio del mes:** órdenes finalizadas sobre asignadas.

### 8.2 Filtros

- Búsqueda por **cuadrilla o vehículo**.
- **Estado del vehículo**: Operativo, Mantenimiento, Limpieza, Herramientas.
- **Vigencia**: activas e inactivas, solo activas o solo inactivas.

### 8.3 Crear una cuadrilla

1. Pulsa **Nueva cuadrilla**.
2. Completa:
   - **Nombre** (obligatorio y único).
   - **Vehículo asignado** (placa o identificador, opcional).
   - **Estado del vehículo**: Operativo, Mantenimiento, Limpieza o Herramientas.
   - **Cuadrilla activa** (marcada por defecto).
3. Pulsa **Crear cuadrilla**.

### 8.4 Editar

Desde la tabla, haz clic en el nombre. Puedes actualizar vehículo, estado y vigencia. Pulsa **Guardar cambios**.

### 8.5 Desactivar una cuadrilla

- Si la cuadrilla tiene **técnicos activos asignados**, el sistema **no permite desactivarla**. Primero reasigna esos técnicos desde **Técnicos**.
- Si no tiene técnicos activos, desmarca **Cuadrilla activa**, confirma y guarda. Dejará de estar disponible para nuevas asignaciones.

### 8.6 Eliminar definitivamente

Solo es posible si la cuadrilla no tiene historial ni técnicos asociados. En caso contrario, el sistema pedirá desactivarla.

---

## 9. Incumplimientos

Listado global de todos los incumplimientos del período, independiente de la carga diaria. Sirve para auditar y dar seguimiento.

### 9.1 Filtros

- Rango de fechas (**Desde** / **Hasta**).
- **Técnico**.
- **Cuadrilla**.
- **Gravedad**: Leve, Moderada o Grave.
- **Tipo de incumplimiento**.

### 9.2 Indicadores

Total de eventos según filtros, cantidad de leves, moderadas y graves.

### 9.3 Tabla

Muestra fecha, tipo, técnico, cuadrilla, gravedad, descripción y acceso a la evidencia. El tipo de incumplimiento es un enlace para editar o eliminar el evento. Incluye paginación y exportación CSV.

Para cargar uno nuevo, pulsa **Registrar incumplimiento**.

---

## 10. Control operativo

Listado global de los controles operativos diarios por cuadrilla, con filtros por rango de fechas y cuadrilla.

### 10.1 Indicadores

- **Cumplimiento del período:** órdenes finalizadas sobre asignadas.
- **Reclamos posteriores** acumulados.
- **Materiales utilizados** y recuperados.
- **Registros cargados** (un registro por cuadrilla y fecha).

### 10.2 Tabla

Columnas: fecha, cuadrilla, asignadas, finalizadas, pendientes, reclamos, materiales utilizados, materiales recuperados, cumplimiento y estado del vehículo. Haz clic en la cuadrilla para editar o eliminar el registro. Incluye paginación y exportación CSV.

Para cargar uno nuevo, pulsa **Nuevo control**.

---

## 11. Informes

Los informes permiten analizar el desempeño y descargar documentos formales.

### 11.1 Informe de desempeño técnico

**Ruta:** Informes → Desempeño técnico

**Filtros**
- Rango de fechas (por defecto, el mes actual).
- Selección de técnico.

**Contenido**
- Ficha del técnico: nombre, legajo, fecha de ingreso, días con parte, estado, cuadrilla y puntaje de actitud sobre 5.
- Totales: instalaciones, reparaciones, bajas, cambios de domicilio, trabajos pendientes y porcentaje de tareas finalizadas.
- **Radar de actitud**: promedio de los 6 ejes en el período (escala 1 a 5).
- **Evolución diaria reciente**: instalaciones, reparaciones y evaluación promedio de los últimos 20 partes.
- **Detalle de evaluación promedio** por eje y conteo de incumplimientos por gravedad.
- **Historial de incumplimientos** del técnico en el período, con enlace al registro.

**Exportaciones**
- **Incumplimientos CSV** del técnico.
- **Exportar ficha técnica a PDF**, con el período seleccionado.

### 11.2 Informes por cuadrilla

**Ruta:** Informes → Cuadrillas

**Filtros**
- Rango de fechas (por defecto, el mes actual).
- Selección de cuadrilla (opcional). Si no se elige, se comparan todas.

**Indicadores**
- Mejor score (sobre 100) y cuadrilla destacada.
- Cumplimiento promedio.
- Reclamos posteriores acumulados.
- Desperdicio de materiales (utilizados no recuperados).

**Comparativo de 8 ejes**
1. **Productividad:** instalaciones y reparaciones del período.
2. **Calidad:** tasa de reclamos sobre órdenes finalizadas.
3. **Cumplimiento:** órdenes finalizadas sobre asignadas.
4. **Rendimiento operativo:** relación finalizadas/asignadas.
5. **Materiales:** utilizados frente a recuperados y desperdicio.
6. **Reincidencia:** eventos repetidos del mismo tipo por un mismo técnico (el primero no cuenta).
7. **Vehículo:** estado operativo reportado por la cuadrilla.
8. **Seguridad:** eventos de negligencia, omisión de responsabilidad y falta de previsión.

**Contenido**
- Gráfico comparativo de indicadores.
- Gráfico de órdenes finalizadas frente a pendientes.
- Tabla comparativa ordenable con todos los ejes y el **score**.
- Lectura de los 8 ejes al pie de la página.

**Detalle por cuadrilla** (al seleccionar una):
- Evolución mensual de instalaciones, reparaciones e incumplimientos.
- Desempeño de los técnicos de la cuadrilla en el período.
- Incumplimientos de la cuadrilla con el técnico que los originó.

**Exportaciones**
- **CSV** con el comparativo completo.
- **PDF** del informe comparativo o del informe de la cuadrilla seleccionada.

### 11.3 Informe de equipos

**Ruta:** Informes → Equipos

**Filtros**
- Rango de fechas (por defecto, últimos 120 días).
- Técnico.
- Cuadrilla.
- **Estado de recepción**: Operativo, Dañado, Para revisión.
- **Destino**: Stock disponible, Laboratorio/Reparación, Baja definitiva.
- **Búsqueda rápida** por número de serie o cliente/abonado.

**Indicadores**
- Equipos recuperados y cuántos están en stock disponible.
- Operativos, dañados y para revisión.

**Manifiesto de equipos**
Columnas: fecha, número de serie (enlace al registro), cliente/abonado, tipo, marca/modelo, técnico, cuadrilla, estado, destino y evidencia. Incluye paginación y ordenamiento por cualquier columna.

**Exportaciones**
- **CSV** del manifiesto.
- **PDF** del manifiesto, respetando los filtros aplicados.

---

## 12. Usuarios y roles

**Ruta:** Administración → Usuarios y roles
**Disponible solo para el rol Administrador.**

### 12.1 Invitar a un usuario

1. Completa **Correo**, **Nombre** y **Rol** (Supervisor o Administrador).
2. Pulsa **Invitar**.
3. La persona recibirá un correo con un enlace para definir su contraseña.

Requisitos técnicos: el servidor debe tener configurada la clave de servicio de Supabase y el envío de correos (SMTP).
En modo demostración, la invitación es simulada y no se envían correos.

### 12.2 Cambiar rol o estado

En la lista **Equipo con acceso**, para cada usuario:
1. Selecciona el **rol**.
2. Marca o desmarca **Activo**.
3. Pulsa **Guardar**.

Un usuario inactivo queda bloqueado para ingresar, aunque su historial se conserva.

### 12.3 Eliminar un usuario

Pulsa el icono de papelera y confirma. La eliminación es definitiva.

### 12.4 Protecciones

- No puedes **quitarte tu propio rol de Administrador** ni **desactivar tu propia cuenta**.
- No puedes **eliminar tu propia cuenta**.
- Solo un Administrador puede gestionar usuarios.

---

## 13. Auditoría

**Ruta:** Administración → Auditoría
**Pensada para administradores.**

Registra quién creó, modificó o eliminó registros operativos. Muestra los **últimos 500 cambios**.

### 13.1 Indicadores

Eventos encontrados, inserciones, actualizaciones y eliminaciones.

### 13.2 Filtros

- Búsqueda por **usuario, registro o tabla**.
- **Tabla**: cuadrillas, técnicos, registros diarios, incumplimientos, métricas de cuadrilla, movimientos de equipos y perfiles.

### 13.3 Tabla

Columnas: fecha y hora, tabla, operación (Insertar, Actualizar, Eliminar), usuario y ID del registro. Incluye paginación y exportación CSV.

Si no hay eventos, puede que falte activar el registro de auditoría en la base de datos; consulta con el administrador técnico.

---

## 14. Evidencias adjuntas

Los formularios de **incumplimientos** y **equipos** permiten adjuntar una evidencia.

1. Pulsa **Adjuntar evidencia**.
2. Selecciona una **imagen o un PDF** de hasta **5 MB**.
3. Espera a que termine la carga.
4. Usa **Ver evidencia** para abrirla en una pestaña nueva.
5. Usa **Reemplazar evidencia** para cambiarla o **Quitar** para eliminarla del formulario.

Notas:
- La evidencia se guarda en el almacenamiento de Supabase y requiere el bucket público "evidencias" configurado.
- En modo demostración no es posible subir evidencias.
- Si el archivo supera 5 MB verás un aviso y deberás reducirlo.

---

## 15. Exportaciones CSV y PDF

### 15.1 CSV

Los listados e informes incluyen botones de exportación CSV. El archivo se descarga y puede abrirse en Excel o Google Sheets. En los informes, el CSV respeta los filtros aplicados.

### 15.2 PDF

Los informes generan PDF formales con:

- Encabezado con el logo de la empresa (o un monograma con sus iniciales si el logo no está disponible).
- Título y período del informe.
- Tablas y gráficos vectoriales.
- Firma del responsable.
- Pie de página.

El logo, el nombre de la empresa y el nombre del responsable se configuran en las variables de entorno de la aplicación. Si un logo externo bloquea su carga, el PDF usa el monograma automáticamente.

---

## 16. Reglas de negocio y validaciones

La aplicación impide o advierte las siguientes situaciones:

| Situación | Comportamiento |
| --- | --- |
| Fecha futura en cualquier carga | No se permite guardar. |
| Parte diario duplicado para el mismo técnico y fecha | Se bloquea y se informa. |
| Control operativo duplicado para la misma cuadrilla y fecha | Se bloquea y se informa. |
| Órdenes finalizadas o pendientes mayores que las asignadas | Se bloquea con mensaje. |
| Número de serie de equipo repetido | Se bloquea; debe ser único. |
| Legajo repetido | Se bloquea; debe ser único. |
| Nombre de cuadrilla repetido | Se bloquea; debe ser único. |
| Desactivar una cuadrilla con técnicos activos | Se bloquea; primero hay que reasignarlos. |
| Eliminar un técnico o cuadrilla con historial | Se bloquea; se debe usar la baja lógica o desactivación. |
| Cantidades negativas | No se permiten. |
| Evaluaciones fuera de 1 a 5 | No se permiten. |
| Adjuntar evidencia mayor a 5 MB | Se rechaza. |
| Quitarse el rol de Administrador o desactivar/eliminar la propia cuenta | Se bloquea. |

---

## 17. Aplicación instalable (PWA) y modo sin conexión

La aplicación puede instalarse como aplicación web desde el navegador:

- **Chrome/Edge en escritorio:** icono de instalar en la barra de direcciones o menú → "Instalar aplicación".
- **Android:** menú del navegador → "Agregar a pantalla de inicio".
- **iOS/Safari:** botón Compartir → "Agregar a pantalla de inicio".

Ventajas: acceso directo con icono propio y apertura a pantalla completa.

**Sin conexión:** si no hay red, se muestra una página de "Sin conexión" con un botón para reintentar. La consulta y el guardado de datos requieren conexión al servidor. Si el problema persiste, cierra sesión y vuelve a ingresar.

---

## 18. Modo demostración

El modo demostración se activa cuando la aplicación no tiene configurada la conexión a Supabase.

- Se puede ingresar sin credenciales reales.
- Se muestran datos de ejemplo realistas.
- Los formularios validan la información, pero **no guardan cambios**.
- La barra superior y el menú muestran el aviso **Modo demostración**.
- La subida de evidencias no está disponible.

Este modo sirve para explorar la aplicación y capacitar usuarios sin afectar datos reales.

---

## 19. Flujo de trabajo recomendado

**Al inicio del día o de la jornada**
1. Verifica en el **Dashboard** las alertas operativas.
2. Revisa si hay técnicos activos sin cuadrilla y reasígnalos si es necesario.

**Durante o al cierre del día**
1. Carga el **parte diario** de cada técnico.
2. Registra los **incumplimientos** con evidencia cuando corresponda.
3. Carga el **control operativo** de cada cuadrilla y actualiza el estado del vehículo.
4. Registra la **recuperación de equipos** del día.

**Semanal o mensual**
1. Revisa **Incumplimientos** y **Control operativo** para auditar el período.
2. Consulta **Informes → Desempeño técnico** para retroalimentar al personal.
3. Consulta **Informes → Cuadrillas** para comparar desempeño y tomar decisiones.
4. Descarga los **PDF** para reuniones o reportes formales.
5. Como Administrador, revisa la **Auditoría** ante cualquier cambio dudoso.

---

## 20. Preguntas frecuentes y solución de problemas

**No puedo iniciar sesión.**
Verifica correo y contraseña. Si persiste, usa **¿Olvidaste tu contraseña?** o solicita al administrador que confirme que tu usuario está activo.

**No recibo el correo de recuperación o invitación.**
El envío depende de la configuración SMTP. Revisa spam y solicita al administrador que valide el servicio de correos.

**No puedo desactivar una cuadrilla.**
Tiene técnicos activos asignados. Reasígnalos primero desde **Técnicos** y vuelve a intentar.

**No puedo eliminar un técnico o una cuadrilla.**
Tiene historial asociado. Usa la baja lógica (desmarcar "activo") o la desactivación para conservar la trazabilidad.

**Me dice que ya existe un parte o un control para esa fecha.**
Ya hay un registro para ese técnico/cuadrilla en esa fecha. Abre el registro existente desde el listado y edítalo.

**Aparece "permission denied for table ...".**
La base de datos no tiene los permisos configurados para usuarios autenticados. Contacta al administrador técnico para aplicar los scripts de permisos y vuelve a iniciar sesión.

**Aparece "relation ... does not exist".**
El esquema de la base de datos no está creado. Contacta al administrador técnico.

**No se puede guardar la evidencia.**
Verifica que el archivo sea imagen o PDF, que no supere 5 MB y que el almacenamiento de evidencias esté configurado.

**El PDF no incluye el logo.**
Puede que la imagen externa bloquee su carga; en ese caso se usa el monograma con las iniciales de la empresa. Verifica también la configuración del logo.

**Los cambios que hago no se guardan.**
Comprueba el aviso de la barra superior: si dice **Datos de demostración**, estás en modo demostración y los cambios no se persisten.

**No veo el menú de Administración.**
Solo está disponible para usuarios con rol **Administrador**.

---

## 21. Glosario

| Término | Significado |
| --- | --- |
| **Cuadrilla** | Equipo de trabajo con un vehículo asignado y un estado operativo. |
| **Parte diario** | Registro diario del rendimiento y la actitud de un técnico. |
| **Incumplimiento** | Falta o evento disciplinario/operativo, con tipo y gravedad. |
| **Control operativo** | Balance diario de órdenes, reclamos y materiales de una cuadrilla. |
| **Movimiento de equipo** | Recuperación o traslado de un equipo, identificado por número de serie. |
| **Reincidencia** | Repetición del mismo tipo de incumplimiento por el mismo técnico; el primer evento no cuenta. |
| **Score** | Puntaje de 0 a 100 que resume el desempeño de una cuadrilla. |
| **Evaluación de actitud** | Promedio de los 6 ejes de conducta, en escala de 1 a 5. |
| **Baja lógica** | Desactivar un registro sin eliminarlo, conservando su historial. |
| **RLS** | Reglas de seguridad a nivel de fila que protegen los datos por usuario autenticado. |
| **PWA** | Aplicación web instalable con icono y funcionamiento tipo aplicación. |

---

## 22. Anexo: fórmulas de los indicadores

- **Porcentaje de tareas finalizadas**
  `(instalaciones + reparaciones + bajas + cambios de domicilio) / (ese total + trabajos pendientes) × 100`

- **Cumplimiento de órdenes**
  `órdenes finalizadas / órdenes asignadas × 100`

- **Tasa de reclamos**
  `trabajos con reclamos / órdenes finalizadas × 100`

- **Recupero de materiales**
  `materiales recuperados / materiales utilizados × 100`

- **Desperdicio de materiales**
  `máximo(0, materiales utilizados − materiales recuperados)`

- **Puntaje de actitud**
  `promedio de puntualidad, uniforme, responsabilidad, cumplimiento de tareas, compañerismo y comunicación con supervisión` (escala 1 a 5).

- **Reincidencia**
  Para cada combinación técnico + tipo de incumplimiento: `cantidad de eventos − 1` (si hay más de uno). La suma de todos los casos es la reincidencia total.

- **Score de cuadrilla (0 a 100)**
  Combina, con ponderación equilibrada: cumplimiento de órdenes, calidad (penaliza reclamos), disciplina (penaliza incumplimientos), seguridad (penaliza eventos de negligencia, omisión de responsabilidad y falta de previsión), productividad relativa frente a la mejor cuadrilla y recupero de materiales. Todos los componentes se limitan entre 0 y 100 antes de promediarse.

---

*Fin del manual.*
