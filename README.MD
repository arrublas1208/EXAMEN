## 📄 Descripción del Proyecto

El proyecto **"TIENDA DE MUSICA"** 

- Registro y seguimiento de **clientes** y sus direcciones.
- Gestión de **CANCIONES**, precios y proveedores.
- Control de **ventas** y sus detalles.
- Administración de **inventarios** por bodega.
- Registro de **compras** y relación con proveedores.

---

## 🖥️ Requisitos del Sistema

Para ejecutar este proyecto, se requiere:

- **Sistema Gestor de Base de Datos:** MySQL **8.0** o superior.
- **Cliente de Administración:** MySQL Workbench (o compatible).
- **Sistema Operativo:** Windows, Linux o macOS.
- Permisos de administrador en MySQL para crear bases de datos, tablas, usuarios y roles.


## 📂 Estructura del Proyecto

El proyecto está compuesto por los siguientes módulos:

### Base de Datos Principal
- Tablas para clientes, direcciones, canciones, proveedores, ventas, inventarios y compras.
- Relaciones mediante llaves foráneas para mantener integridad referencial.

### Consultas (`DQL_SELECT.sql`)
- Consultas predefinidas para obtener métricas, reportes y listados de clientes, ventas y géneros musicales.

### Funciones (`DQL_FUNCIONES.sql`)
- Funciones personalizadas para calcular gastos, promedios de precios, duraciones y descuentos según frecuencia de compra.

### Eventos (`DQL.EVENTOS.sql`)
- Automatizaciones para generación de reportes, actualización de saldos y limpieza de registros antiguos.

### Triggers (`DQL_TRIGGERS.sql`)
- Disparadores para mantener datos consistentes y registrar cambios importantes en auditorías.

---

## 🚀 Instalación

1. Clonar o descargar el repositorio del proyecto.
2. Abrir MySQL Workbench o tu cliente de base de datos preferido.
3. Ejecutar el script `Chinook_MySql.sql` para crear la base de datos y tablas base.
4. Ejecutar los scripts:
   - `DQL_SELECT.sql`
   - `DQL_FUNCIONES.sql`
   - `DQL.EVENTOS.sql`
   - `DQL_TRIGGERS.sql`

---

## 🛠️ Uso

- Las **consultas** permiten extraer información relevante como los clientes más activos, ventas por género, álbumes más vendidos, etc.
- Las **funciones** y **eventos** automatizan cálculos y procesos repetitivos.
- Los **triggers** garantizan integridad y registran cambios importantes en la información.

---

## 📌 Notas

- Asegúrate de habilitar **EVENTOS** en MySQL ejecutando:
  ```sql
  SET GLOBAL event_scheduler = ON;
