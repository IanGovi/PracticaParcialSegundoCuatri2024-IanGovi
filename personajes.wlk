import localidades.*


class Ejercito {
    const property integrantes = #{}

    method potencialOfensivoTotal() = integrantes.sum({ integrante => integrante.potencialOfensivo()})
    method top10MasPoderosos() = integrantes.sortedBy({i => -i.potencialOfensivo()}).take(10)
    method invadir(localidad) {if (self.potencialOfensivoTotal() > localidad.potencialOfensivoTotal()) {
        localidad.desalojarZona()
        // NO HICE LO DE LOS 10 MAS PODEROSOS
        integrantes.forEach({personaje => localidad.agregarHabitante(personaje)})
        }

    }
}

class Personaje {
    var fuerza
    var inteligencia
    var rol
    
    method fuerza() = fuerza
    method inteligencia() = inteligencia
    method rol() = rol
    method cambiarRol(nuevoRol) {rol = nuevoRol}

    method potencialOfensivo() = fuerza * 10 + rol.extraPotencial(self)
    method esInteligente()
    method esGroso() = self.esInteligente() || rol.esGrosoEnRol(self)
    
}

class Orcos inherits Personaje {
    override method potencialOfensivo() = super() * 1.1
    override method esInteligente() = false
}

class Humanos inherits Personaje {
    override method esInteligente() = inteligencia > 50
}

class Rol {
    method extraPotencial(personaje)
    method esGrosoEnRol(personaje)
}

class Guerrero inherits Rol {
    override method extraPotencial(personaje) = 100
    override method esGrosoEnRol(personaje) = personaje.fuerza() > 50
}

class Brujo inherits Rol {
    override method extraPotencial(personaje) = 0
    override method esGrosoEnRol(personaje) = true
}

class Cazador inherits Rol {
    var mascota = null
    
    method asignarMascota(unaMascota) {
        mascota = unaMascota
    }
    
    override method extraPotencial(personaje) =
        if (mascota != null) {
            if (mascota.tieneGarras()) {
                mascota.fuerza() * 2
            } else {
                mascota.fuerza()
            }
        } else {
            0
        }
    override method esGrosoEnRol(personaje) = if (mascota != null) {mascota.esLongeva()} else false
    
}

class Mascota {
    var fuerza
    var edad
    var tieneGarras

    method cambiarEstadoGarras() {tieneGarras = !tieneGarras}
    method cumplirAños() {edad += 1}
    method esLongeva() = edad > 10
}