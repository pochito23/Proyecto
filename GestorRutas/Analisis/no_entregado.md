~~~
@version 0.2.0
@author jcoreaa@unah.hn 20231003748
@author acxel.canales@unah.hn 20241000716
@author janior.barahona@unah.hn 20221003748

date 24/11/26
~~~

# No Entregado — Zentura (Gestor de Rutas Turísticas y Conexiones de Transporte)

En este archivo listamos lo que pide la definición del proyecto y que no se incluye en esta Entrega Final, junto con la razón en cada caso. Para esta entrega nos enfocamos en el backend: la base de conocimientos en Prolog, los scripts de Python y los servicios y endpoints en PHP. Están terminados los endpoints `destinos`, `consultas`, `rutas` y `estadisticas`. El frontend quedó como una base funcional que todavía no consume la API.

---

## 1. Endpoints que faltan en la API

- **Qué se pedía:** los endpoints en `public/api/` para consultar la base de conocimientos, destinos, las 4 rutas alternativas, estadísticas, tema y limpieza del modelo.
- **Qué hay:** `destinos`, `consultas` (guía, turista, destinos relacionados y frecuencia), `rutas` (una ruta por petición, `?n=1` a `?n=4`) y `estadisticas`.
- **Qué falta:** la lógica de los endpoints `kb`, `tema` y `limpiar`, que por ahora solo tienen la plantilla base.
- **Por qué:** priorizamos los endpoints que alimentan las rutas y las estadísticas.

## 2. Ruta 4 sin resultado con los datos actuales

- **Qué se pedía:** 4 rutas alternativas.
- **Qué hay:** el endpoint `api/rutas/` responde para las rutas 1, 2 y 3.
- **Qué falta:** la ruta 4. El grupo 4 tiene 35 personas y ningún recorrido de 3 destinos conectados tiene capacidad para tantas, así que el endpoint responde `status: false`.
- **Por qué:** es una restricción de los datos del modelo (`grupo/3` y `destino/5`), no del código. Ajustar el tamaño del grupo 4 o agregar destinos con más capacidad lo resuelve.

## 3. Conexión del frontend con la API

- **Qué se pedía:** que la interfaz consulte los endpoints de `public/api/` de forma asíncrona (`fetch`) y muestre los datos que genera Prolog.
- **Qué hay:** el módulo `fetch.js` con la función `conseguirDatos`. El frontend muestra los destinos con filtro por tipo, el cambio de tema y los tres modales (Acerca de, Estadísticas y Ayuda).
- **Qué falta:** el frontend usa una lista de destinos escrita en `datos.mjs` y las estadísticas de su modal se calculan sobre esa lista. Falta reemplazarlas por llamadas a `api/destinos/` y `api/estadisticas/`.
- **Por qué:** nos enfocamos primero en que PHP, Prolog y Python se comunicaran y devolvieran JSON válido.

## 4. SPA 1: buscador, listado de la base y consultas especiales

- **Qué se pedía:** mostrar y buscar toda la base de conocimientos por categoría, y las consultas especiales.
- **Qué hay:** el endpoint `api/consultas/`, ya probado.
- **Qué falta:** el buscador, el listado completo de la base (depende del endpoint `kb`) y los botones de consulta en pantalla.
- **Por qué:** quedó pendiente la parte visual para la Entrega Definitiva.

## 5. SPA 2: las 4 rutas alternativas

- **Qué se pedía:** mostrar las 4 rutas alternativas, generadas por deducciones de Prolog y pedidas en varias peticiones.
- **Qué hay:** la regla `ruta_alternativa/4` en `baseConocimientos.pl` y el endpoint `api/rutas/`.
- **Qué falta:** la vista del SPA 2 con la tabla de propuestas y las peticiones desde JavaScript.
- **Por qué:** quedó pendiente junto con el resto del frontend.

## 6. Botón "Limpiar el Modelo de Datos"

- **Qué se pedía:** borrar el contenido de `baseConocimientos.pl` y guardar un respaldo `CDM_YYYYMMDDHHMMSS.pl`, con confirmación previa.
- **Qué hay:** la carpeta del endpoint (`api/limpiar/`).
- **Qué falta:** el código PHP de respaldo y vaciado, el botón en el SPA 1 y la confirmación en el modal inferior.
- **Por qué:** no llegamos a implementar la escritura y el respaldo de archivos en el servidor.

## 7. Tema claro/oscuro guardado en el servidor

- **Qué se pedía:** guardar la preferencia del tema en un JSON leído y escrito por PHP, fuera de la carpeta pública.
- **Qué hay:** la carpeta del endpoint (`api/tema/`). El botón de tema del frontend alterna entre claro y oscuro.
- **Qué falta:** el JSON de preferencias fuera de `public/`, la lectura y escritura desde PHP y la conexión con el frontend.
- **Por qué:** quedó pendiente para la Entrega Definitiva junto con la parte visual.

## 8. Estadísticas visuales desde el servidor

- **Qué se pedía:** estadísticas visuales, porcentuales y numéricas, sin librerías.
- **Qué hay:** el endpoint `api/estadisticas/` con totales, ocupación frente al límite, turistas por perfil, destinos por tipo y tiempo de cada ruta.
- **Qué falta:** que el modal use los datos del endpoint y los gráficos de perfiles, ocupación y tiempos.
- **Por qué:** depende de la conexión del frontend con la API (punto 3).

