# Biblioteca de assets e importación de tus archivos antiguos

## Cómo usar la biblioteca
Abre **Archivo → Biblioteca**. Verás:
- **Categorías** a la izquierda, con cuántos assets tiene cada una.
- **Buscador** por nombre o categoría, **orden** (más recientes, nombre, tamaño) y **filtros**: todos, en la nube o pendientes de subir, y "Caben en el tablero".
- **Cuadrícula de assets** con su vista previa, nombre, tamaño y categoría.
- **Panel de detalles** a la derecha: al seleccionar un asset puedes cambiarle el nombre y la categoría, añadirlo, abrirlo o eliminarlo.

## Añadir un asset al tablero (sello)
- Selecciona el asset y pulsa **Añadir como capa**, o haz **doble clic** sobre él.
- Se crea una **capa nueva**, con el asset centrado. El tamaño del tablero y el resto de capas no cambian.
- Después puedes moverlo con la herramienta ✥, escalarlo o rotarlo desde la pestaña **Capas**.
- Si el asset es más grande que el tablero, la parte que sobra queda fuera, y la app lo avisa.
- **Abrir como proyecto** sí reemplaza el tablero por el asset, con su tamaño.

También puedes añadir un archivo suelto como sello desde la pestaña **Capas → Cargar sello…**

## Guardar tu diseño como asset
**Guardar diseño actual…** pide un nombre y una categoría (opcional) y te deja elegir entre todas las capas visibles o solo la capa activa. Se recorta al contenido, para que el asset ocupe solo lo necesario. Las zonas vacías quedan transparentes.

## Importar tus archivos de la app antigua
Pulsa **Importar archivos…** y selecciona todos los que quieras a la vez.
- **Archivos `.pixelart` de la app antigua** (los que tienen `gridWidth`, `gridHeight` y `pixelData`) y los `.pixelart` de esta app. Las posiciones que no aparecen en el archivo quedan vacías y transparentes.
- **Imágenes PNG o JPG** de una cuadrícula de puntos, como las que exportaba la app antigua. La app detecta los círculos, ignora las reglas con números y reconstruye el asset. La casilla **Blanco = vacío (imágenes)** hace que los círculos blancos cuenten como posiciones vacías, como en la app antigua.
- **Nombre y categoría** salen del nombre del archivo, con la forma `Categoría - Nombre`. Por ejemplo, `Animals - Bear (1) - friendly bear.pixelart` se guarda como "Bear (1) - friendly bear" en la categoría "Animals". La primera parte antes de " - " es la categoría y el resto es el nombre. También se reconoce la forma con guiones bajos (`Animals_-_Bear__1_-_friendly_bear_`), que es como algunos sistemas renombran los archivos al subirlos. Si el archivo no tiene " - ", queda en "Sin categoría".
- **Assets ya importados sin categoría:** si en tu biblioteca hay assets cuyo nombre empieza por la categoría (por ejemplo "Animals - Bear"), arriba de la lista aparece un aviso con el botón **Mover a su categoría**. Lo corrige de una vez, también en la nube.
- Los **duplicados** (mismo nombre, categoría y contenido) se omiten, y la app avisa de cuántos se importaron, cuántos ya existían y cuántos no se pudieron leer.
- Si la nube está conectada, los assets se suben en lotes de 50.

## Si un archivo no se importa
Mándame un ejemplo de ese archivo y adapto el importador. Hoy se reconocen dos formatos de `.pixelart`: el de esta app y el de la app antigua con `pixelData`.
