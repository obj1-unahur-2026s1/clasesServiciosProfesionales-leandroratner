class Universidad{

  var provinciaAlojada
  var honorariosRecomendados
  var donaciones

  method honorariosRecomendados() = honorariosRecomendados
  method provinciaAlojada() = provinciaAlojada
  method donaciones() = donaciones
  method sumarDonaciones(unImporte){
    donaciones = donaciones + unImporte
  }
 

}

class ProfesionalVinculado {

  var universidadDondeEstudio 

  method universidadDondeEstudio() = universidadDondeEstudio 

  method provinciasDondePuedeTrabajar() {
    return [universidadDondeEstudio.provinciaAlojada()]
  }
  method honorarios() {
   return universidadDondeEstudio.honorariosRecomendados()
  } 
  method cobrar(unImporte){
     universidadDondeEstudio.sumarDonaciones(unImporte) / 2
  }
}

class ProfesionalAsociado{
  
  var universidadDondeEstudio 

  method universidadDondeEstudio() = universidadDondeEstudio

  method provinciasDondePuedeTrabajar() {
    return ["Entre Rios","Corrientes", "Santa Fe"]
  }
  method honorarios() = 3000

  method cobrar(unImporte){
    asociacionProfesionalesLitoral.registrarRecaudacion(unImporte)
  }
}
object asociacionProfesionalesLitoral {
  var totalRecaudado = 0
  method totalRecaudado() = totalRecaudado
  method registrarRecaudacion(unImporte){
    totalRecaudado = totalRecaudado + unImporte
  }
}

class ProfesionalLibre {
  var universidadDondeEstudio
  var totalRecaudado = 0

  const provinciasDondePuedeTrabajar 

  var honorarios

  method honorarios() = honorarios
  method universidadDondeEstudio() = universidadDondeEstudio
  method provinciasDondePuedeTrabajar() = provinciasDondePuedeTrabajar

  method cobrar(unImporte){
    totalRecaudado = totalRecaudado + unImporte
  }
  method transferir(unImporte){
    if(totalRecaudado < unImporte){
      self.error("No tengo suficiente dinero")
    }
      totalRecaudado = totalRecaudado - unImporte
  }
  
  method pasarDinero(unProfesional, unImporte){
    self.transferir(unImporte)
    unProfesional.cobrar(unImporte)
  }

}

class Empresa {
  const profesionales = []
  var honorarioDeReferencia
  const clientes = []

  
  method honorarioDeReferencia() = honorarioDeReferencia 

  method cantidadProfesionalesQueEstudiaronEn(unaUniversidad){
    return profesionales.count({p=>p.universidadDondeEstudio() == unaUniversidad})
  }
  method conjuntoDeProfesionalesCaros(){
    return profesionales.filter({p=>self.esProfesionalCaro(p)}).asSet() //para pasarlo a conjunto 
  }
  method esProfesionalCaro(unProfesional) {
    return unProfesional.honorarios()  > self.honorarioDeReferencia()
  }

  method profesionalMasBarato(){
    return profesionales.min({p=>p.honorarios()})
  }

  method esDeGenteAcotada(){
    return profesionales.all({p=>p.provinciasDondePuedeTrabajar().size() <= 3})
  }

  method universidadesFormadoras(){
    return profesionales.map({p=>p.universidadDondeEstudio()}).asSet() //el map transforma la lista en las universidades. El filter aca no va
  }
  method puedeSatisfacerA(unSolicitante){
    return profesionales.any({p=> unSolicitante.puedeSerAtendidoPor(p)})
  }

  // Etapa 4
  method darServicio(unSolicitante){
    if(self.puedeSatisfacerA(unSolicitante)){
    self.profesionalQuePuedeAtenderA(unSolicitante).cobrar(self.profesionalQuePuedeAtenderA(unSolicitante).honorarios())
    clientes.add(unSolicitante)
    }
  }
  method profesionalQuePuedeAtenderA(unSolicitante){
    return profesionales.find({p=> unSolicitante.puedeSerAtendidoPor(p)})
  }
  method cuantosClientesTiene(){
    return clientes.size()
  }
  method tieneComoClienteA(unSolicitante){
    return clientes.contains(unSolicitante)
  }

  // Desafio final
  method profesionalPocoAtractivo(unProfesional){
    return unProfesional.provinciasDondePuedeTrabajar().all({ unaProvincia => 
            self.hayOtroProfMejor(unaProvincia, unProfesional)})
  }

  method hayOtroProfMejor(unaProvincia, elProfesionalOriginal){
    return profesionales.any({ p =>
        p != elProfesionalOriginal
    and p.honorarios() < elProfesionalOriginal.honorarios() 
    and p.provinciasDondePuedeTrabajar().contains(unaProvincia)
    })
  }

  
}

// Etapa 2 - Solicitantes

class Persona {

  method puedeSerAtendidoPor(unProfesional){
    return  unProfesional.provinciasDondePuedeTrabajar().contains(self.viveEnProvincia())
  }


  var viveEnProvincia
  method viveEnProvincia() = viveEnProvincia


}

class Institucion {
  const universidades = []

  method puedeSerAtendidoPor(unProfesional){
    return universidades.contains(unProfesional.universidadDondeEstudio())
  }
}


class Club {

  const provinciasDondeEsta = #{}
  method puedeSerAtendidoPor(unProfesional){
    return provinciasDondeEsta.any({p=> unProfesional.provinciasDondePuedeTrabajar().contains(p)}) 
  }

  method provinciasDondeEsta() = provinciasDondeEsta

}
