object galvan {
    var sueldo = 15000
    const jefe = gimenez

    method incrementarSueldo (cantidad) {
        sueldo = cantidad
    }

    method sueldo () {
        return sueldo
    }
}


object baigorria {
    var cantidadDeEmpanadas = 0
    const jefe = gimenez
    

    method vender (cantidad) {
        cantidadDeEmpanadas = cantidadDeEmpanadas + cantidad
    }
    method sueldo () {
        return cantidadDeEmpanadas * 15
    }
}

object gimenez {
    var fondo = 300000

    method pagarSueldo (empleado) {
        fondo = fondo - empleado.sueldo() 
    }
}