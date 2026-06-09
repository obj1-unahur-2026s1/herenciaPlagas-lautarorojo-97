// Objeto para manejar el criterio global de las huertas
object configuracionHuertas {
    var property nivelProduccionBueno = 100 // Un valor por defecto, modificable
}

// ELEMENTOS
class Hogar {
    var property nivelMugre
    var property confort
    
    method esBueno() = nivelMugre <= (confort / 2)
    
    method recibirAtaque(plaga) {
        nivelMugre += plaga.nivelDano()
    }
}

class Huerta {
    var property capacidadProduccion
    
    method esBueno() = capacidadProduccion > configuracionHuertas.nivelProduccionBueno()
    
    method recibirAtaque(plaga) {
        capacidadProduccion -= (plaga.nivelDano() * 0.1)
        if (plaga.transmiteEnfermedades()) {
            capacidadProduccion -= 10
        }
    }
}

class Mascota {
    var property nivelSalud
    
    method esBueno() = nivelSalud > 250
    
    method recibirAtaque(plaga) {
        if (plaga.transmiteEnfermedades()) {
            nivelSalud -= plaga.nivelDano()
        }
    }
}

// BARRIO
class Barrio {
    const property elementos = []
    
    method agregarElemento(elemento) { elementos.add(elemento) }
    
    method cantidadElementosBuenos() = elementos.count({ e => e.esBueno() })
    method cantidadElementosNoBuenos() = elementos.count({ e => !e.esBueno() })
    
    method esCopado() = self.cantidadElementosBuenos() > self.cantidadElementosNoBuenos()
}