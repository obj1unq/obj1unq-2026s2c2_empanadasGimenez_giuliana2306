object gimenez {
    var fondo = 300000

    method pagarSueldo (empleado) {
        self.validarPagarSueldo(empleado)
        fondo = fondo - empleado.sueldo() 
        empleado.cobrar()
    }
    method validarPagarSueldo(empleado) {
      if (not self.puedePagarSueldoA(empleado)) {
        self.error("No se puede pagar el sueldo al empleado")
      }
    }
    method puedePagarSueldoA(empleado) {
      return empleado.sueldo() <= fondo
    }
}

