module tero::cuestionario {
    use std::string::{String, utf8};
    use std::vector;
    use sui::object;
    use sui::tx_context;
    use sui::transfer;

    public struct PreguntasDePeliculas has key { 
        id: UID,
        pelicula: vector<String>,
        genero: String,
        fecha: u16,
        adaptacion_literaria: bool,
    }

    public struct PreguntasDeJuegos has key { // preguntas de peliculas
        id: UID,
        games: vector<String>,
        categoria: String,
        fecha: u16,
    }

    public fun preguntas_pelis(ctx: &mut TxContext) { //Detalles de la pelicula
        let mut juego = PreguntasDePeliculas {
            id: object::new(ctx),
            pelicula: vector::empty<String>(),
            fecha: 2001,
            genero: utf8(b"Fantasia y Aventura"),
            adaptacion_literaria: true,
        };
        vector::push_back(&mut juego.pelicula, utf8(b"El señor de los anillos"));
        transfer::transfer(juego, tx_context::sender(ctx));

        let mut pregunta1 = PreguntasDePeliculas {
            id: object::new(ctx),
            pelicula: vector::empty<String>(),
            fecha: 2001,
            genero: utf8(b"Fantasia y Aventura"),
            adaptacion_literaria: true,
        };
        vector::push_back(&mut pregunta1.pelicula, utf8(b"Harry Potter"));
        transfer::transfer(pregunta1, tx_context::sender(ctx));

        let mut pregunta2 = PreguntasDePeliculas {
            id: object::new(ctx),
            pelicula: vector::empty<String>(),
            fecha: 2005,
            genero: utf8(b"Drama y Romance"),
            adaptacion_literaria: true,
        };
        vector::push_back(&mut pregunta2.pelicula, utf8(b"Orgullo y Prejuicio"));
        transfer::transfer(pregunta2, tx_context::sender(ctx));
    }

    public fun preguntas_juegos(ctx: &mut TxContext) { // preguntas juegos
        let mut videogames = PreguntasDeJuegos {
            id: object::new(ctx),
            games: vector::empty<String>(),
            fecha: 2009,
            categoria: utf8(b"Juego de Construcción"),
        };
        vector::push_back(&mut videogames.games, utf8(b"Minecraft"));
        transfer::transfer(videogames, tx_context::sender(ctx));

        let mut segunda = PreguntasDeJuegos {
            id: object::new(ctx),
            games: vector::empty<String>(),
            fecha: 1998,
            categoria: utf8(b"Acción"),
        };
        vector::push_back(&mut segunda.games, utf8(b"The Legend of Zelda"));
        transfer::transfer(segunda, tx_context::sender(ctx));

        let mut tercera = PreguntasDeJuegos {
            id: object::new(ctx),
            games: vector::empty<String>(),
            fecha: 2015,
            categoria: utf8(b"Juego de Rol: RPG"),
        };
        vector::push_back(&mut tercera.games, utf8(b"The Witcher 3: Wild Hunt"));
        transfer::transfer(tercera, tx_context::sender(ctx));
    }

    public fun add(juego: &mut PreguntasDePeliculas, item: String) {
        vector::push_back(&mut juego.pelicula, item);
    }

    public fun mostrar_pregunta(_p: &PreguntasDePeliculas) {
        // Implementación futura
    }

    public fun mostrar_pregunta2(_p: &PreguntasDeJuegos) {

    }

    public fun test(ctx: &mut TxContext) {
        preguntas_pelis(ctx);
        preguntas_juegos(ctx);
    }
}