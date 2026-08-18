object galvan {
    var sueldo = 15000
    const jefe = gimenez

    method incrementarSueldo (cantidad) {
        sueldo = cantidad
    }

    method sueldo () {
        return sueldo
    }

    method cobrar () {
    } 
}


object baigorria {
    var cantidadDeEmpanadas = 0
    var cobrado = 0
    const jefe = gimenez
    

    method vender (cantidad) {
        cantidadDeEmpanadas = cantidadDeEmpanadas + cantidad
    }
    method sueldo () {
        return cantidadDeEmpanadas * 15
    }
    method totalCobrado () {
        return cobrado
    }
    method cobrar () {
        cobrado = cobrado + cantidadDeEmpanadas * 15
        cantidadDeEmpanadas = 0
    }
}

object gimenez {
    var fondo = 300000

    method pagarSueldo (empleado) {
        fondo = fondo - empleado.sueldo() 
        empleado.cobrar()
    }
}