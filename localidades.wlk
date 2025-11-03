import personajes.*


class Localidad {
    const property habitantes = #{}

    method agregarHabitante(personaje) {habitantes.add(personaje)}

    method quitarHabitante(personaje) {habitantes.remove(personaje)}
    method potencialOfensivoTotal() = habitantes.sum({integrante => integrante.potencialOfensivo()})
    method desalojarZona() {habitantes.clear()}
}

class Aldea inherits Localidad {
    const tamaño

    override method agregarHabitante(personaje) {if (habitantes.size() < tamaño * 10) {super(personaje)}}
}

class Ciudad inherits Localidad {
  
}