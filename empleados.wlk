object galvan {
    var sueldo = 15000
    const jefe = gimenez
    var debo = 0
    var dinero = 0

    method incrementarSueldo (cantidad) {
        sueldo = cantidad
    }

    method sueldo () {
        return sueldo
    }

    method cobrar () {
        dinero = dinero + sueldo

        if (dinero >= debo) {
            dinero = dinero - debo
            debo = 0
        } else {
            debo = debo - dinero
            dinero = 0
        }
    }

    method deuda() {
        return debo
    }

    method dinero() {
        return dinero
    }

    method gastar(cuanto) {
        if (dinero >= cuanto) {
            dinero = dinero - cuanto
        } else {
            debo = debo + cuanto - dinero
            dinero = 0
        }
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
    method fondo() {
        return fondo
    }
}