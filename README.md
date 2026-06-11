# Proyecto NexShop: Base de Datos Relacional desde Cero

Este repositorio contiene el análisis, diseño conceptual, modelo lógico e implementación física de la base de datos de **NexShop Group S.A.**

*   **Alumno:** [Ana Villalba Chia]

---

## 1. Descripción de la Empresa Modelada

**NexShop Group S.A.** es una empresa de distribución y venta al por menor fundada en 2015 con sede en Valencia. Opera de forma omnicanal bajo dos líneas de negocio integradas: una plataforma de comercio electrónico online y una red de tres tiendas físicas ubicadas en Valencia, Madrid y Barcelona. Ambas líneas de negocio comparten el mismo catálogo de más de 2000 referencias de productos, pero gestionan personal, flujos logísticos y procesos de venta independientes.

---

## 2. Estructura de Carpetas

El repositorio está organizado siguiendo estrictamente la estructura solicitada por el cliente:

```text
mi-proyecto-nexshop/
 |
 |-- README.md                   ← Este archivo
 |-- docs/
 |   |-- memoria.pdf             ← Memoria de análisis (PDF)
 |   |-- modelo_relacional.pdf   ← Modelo relacional (PDF)
 |   |-- diagrama_er.png         ← Diagrama Entidad-Relación (PNG)
 |
 |-- sql/
 |   |-- schema.sql              ← Tablas con restricciones y FKs
 |   |-- datos.sql               ← Datos de prueba
 |
 |-- consultas/
     |-- consultas.sql           ← Consultas implementadas
```

---

## 3. Instrucciones de Importación y Ejecución

### 3.1. Requisitos Previos
*   Tener instalado un servidor de base de datos compatible con **MySQL 8.0+** o **MariaDB**.
*   Tener acceso a la línea de comandos de MySQL o a un cliente gráfico.

### 3.2. Paso 1: Crear e importar la estructura
Para recrear la base de datos completa (`nexshop_db`), ejecuta el script `schema.sql`. Puedes hacerlo desde la consola de MySQL:

```bash
mysql -u tu_usuario -p < sql/schema.sql
```

O abriendo el archivo `sql/schema.sql` en tu editor gráfico favorito y ejecutando todo el script.

### 3.3. Paso 2: Poblar la base de datos con datos de prueba
Una vez creada la estructura, importa los datos de prueba ejecutando el script `datos.sql`:

```bash
mysql -u tu_usuario -p < sql/datos.sql
```

### 3.4. Paso 3: Ejecutar las consultas
Puedes ejecutar las consultas comentadas una a una o en lote importando el archivo de consultas:

```bash
mysql -u tu_usuario -p < consultas/consultas.sql
```

---

## 4. Diagrama Entidad-Relación (ER)

El diagrama completo de la base de datos, con entidades, atributos y cardinalidades bien marcadas, se encuentra disponible en:

👉 **[docs/diagrama_er.png](docs/diagrama_er.png)**

*(Puedes abrir el archivo directamente en tu navegador o visor de imágenes)*

---

## 5. Tablero de Proyecto

| Fase | Entregable | Estado |
|---|---|---|
| 1 | Análisis y Memoria de Análisis | ✅ Completada |
| 2 | Diseño del Diagrama ER | ✅ Completado |
| 3 | Modelo Relacional lógico | ✅ Completado |
| 4 | Script DDL de base de datos | ✅ Completado |
| 5 | Inserción de Datos | ✅ Completadas |
| 6 | Desarrollo de 14 consultas SQL | ✅ Completadas |
| 7 | Repositorio GitHub | ✅ Publicado |