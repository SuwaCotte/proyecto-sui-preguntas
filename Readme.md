# Módulo Tero: Cuestionario

Este módulo está diseñado para manejar un cuestionario sobre películas y videojuegos. Define estructuras para almacenar preguntas y detalles de películas y juegos, así como funciones para crear y transferir estos datos.

## Estructuras

### `PreguntasDePeliculas`
- **Descripción**: Representa una serie de preguntas relacionadas con películas.
- **Campos**:
  - `id`: Identificador único del objeto.
  - `pelicula`: Vector que almacena los nombres de las películas.
  - `genero`: Género de la película (ej. "Fantasia y Aventura").
  - `fecha`: Año de lanzamiento de la película.
  - `adaptacion_literaria`: Booleano que indica si la película es una adaptación de una obra literaria.

### `PreguntasDeJuegos`
- **Descripción**: Representa una serie de preguntas relacionadas con videojuegos.
- **Campos**:
  - `id`: Identificador único del objeto.
  - `games`: Vector que almacena los nombres de los videojuegos.
  - `categoria`: Categoría del videojuego (ej. "Juego de Construcción").
  - `fecha`: Año de lanzamiento del videojuego.

## Funciones

### `preguntas_pelis(ctx: &mut TxContext)`
- **Descripción**: Crea y transfiere objetos de tipo `PreguntasDePeliculas` con detalles de varias películas.
- **Operaciones**:
  - Se crean tres instancias de `PreguntasDePeliculas` con diferentes títulos y géneros.
  - Cada instancia se transfiere al remitente de la transacción.

### `preguntas_juegos(ctx: &mut TxContext)`
- **Descripción**: Crea y transfiere objetos de tipo `PreguntasDeJuegos` con detalles de varios videojuegos.
- **Operaciones**:
  - Se crean tres instancias de `PreguntasDeJuegos` con diferentes títulos y categorías.
  - Cada instancia se transfiere al remitente de la transacción.

### `add(juego: &mut PreguntasDePeliculas, item: String)`
- **Descripción**: Agrega un nuevo título de película al vector `pelicula` de un objeto `PreguntasDePeliculas`.
- **Parámetros**:
  - `juego`: Referencia mutable a un objeto `PreguntasDePeliculas`.
  - `item`: El nombre de la película a agregar.

### `mostrar_pregunta(_p: &PreguntasDePeliculas)`
- **Descripción**: Esta función está destinada a mostrar preguntas de películas. La implementación se dejará para futuras versiones.

### `mostrar_pregunta2(_p: &PreguntasDeJuegos)`
- **Descripción**: Esta función está destinada a mostrar preguntas de videojuegos. La implementación se dejará para futuras versiones.

### `test(ctx: &mut TxContext)`
- **Descripción**: Función de prueba que invoca `preguntas_pelis` y `preguntas_juegos` para verificar que se ejecuten correctamente.
- **Parámetros**:
  - `ctx`: Contexto de la transacción para crear y transferir objetos.

## Uso

Para ejecutar las pruebas, utiliza el comando: