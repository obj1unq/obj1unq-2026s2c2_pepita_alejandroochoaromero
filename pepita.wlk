object pepita {
  var energia = 100
  
  method volar(distancia) {
    energia = energia - 10 - distancia/10
  }

  method descansar() {
    energia = energia + 10
  }

  method estaCansada() {
    return if (energia < 30) { 
      "pepitaEstaCansada"
    } else {
      "pepitaNoEstaCansada"
    }
  }

  method comer(alimento) {
    energia = energia + alimento.energiaQueAporta()
  }
}

object alpiste {
  method energiaQueAporta() {
    return 25
  }
}

object manzana {
  const caloriasBase = 20
  var gradoDeMadurez = 1

  method madurar() {
    gradoDeMadurez = gradoDeMadurez + 1
  }

  method energiaQueAporta() {
    return caloriasBase * self.escala()
  }

  method escala() {
    return if (gradoDeMadurez < 3){
      gradoDeMadurez
    }
    else {0}
  }
}

object pepon {
  var energia = 30
  
  method volar(distancia) {
    energia = energia - 20 - distancia * 2
  }

  method descansar() {
    energia = energia + 10
  }

  method estaCansado() {
    return if (energia < 34) { 
      "peponEstaCansado"
    } else {
      "peponNoEstaCansado"
    }
  }

  method comer(alimento) {
    energia = energia + alimento.energiaQueAporta()/2
  }
}

object rebeca {
  var ave = pepita
  var vecesAlimentados = 0

  method ave (_ave){
    ave = _ave
  }

  method alimentar (alimento){
    ave.comer(alimento)
    vecesAlimentados = vecesAlimentados + 1
  }

  method cenas(){
    return vecesAlimentados
  }

  method entrenar(_ave){
    vecesAlimentados = 0
  }
} 
