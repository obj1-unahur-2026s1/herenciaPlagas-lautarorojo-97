class Plaga{
    const poblacion
    method transmiteEnfermedad(){
        return poblacion > 10
        && self.condicionAdicional()
    }
    method condicionAdicional()
    method nivelDeDanio()
    method atacar(unElemento){
        unElemento.recibirAtaqueDe(self)
        self.efectosDeAtacar(self)
        poblacion = poblacion * 1.1
    }
}

class Cucarachas inherits Plaga{
    var pesoPromedio
    override method nivelDeDanio(){
        return poblacion
    }
    override method condicionAdidicional(){
        return peso >= 10
    }
    override method atacar(unElemento){
        super(unElemento)
        pesoPromedio = pesoPromedio + 2

    }
}

class Pulgas inherits Plaga{
    override method nivelDeDanio() = poblacion *2
    override method condicionAdicional() = true
}

class Garrapatas inherits Pulgas{
    override method atacar(unElemento){
        unElemento.recibirAtaqueDe(self)
        poblacion = poblacion * 1.2
    }
}

class Mosquitos inherits Plaga{
    override method nivelDeDanio() = poblacion
    override method condicionAdicional() poblacion % 3 == 0
}