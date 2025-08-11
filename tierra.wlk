//ARMAS PELIGROSAS
//Integrante 1
object baculo {
  var property poderBase = 250
  const maximoPoder = 400 
  
  method otorgaPoder(guerrero) = self.poderIntermedio(guerrero).min(maximoPoder)

  method poderIntermedio(guerrero) = poderBase * if(guerrero.tienePocaVida()) 2 else 1

}

//Integrante 2
object espada{
  const coeficienteMultiplicativoMagico = 10
  var property magiaQueRige = elfica

  method otorgaPoder(guerrero) = coeficienteMultiplicativoMagico * magiaQueRige.poderEspada(guerrero)
}
object elfica{
  method poderEspada(guerrero) = 25
}
object enana{
  method poderEspada(guerrero) = guerrero.vida().div(2)
}

//Integrante 3 
object flechaDeBronce {
  const puntosIniciales = 100
  const fechaLustrada = new Date(year = 2024, month = 1, day = 1)
  var property fechaActual = fechaUsado
  
  method diasLuegoDelLustrado() =  (fechaActual.today() - fechaLustrada)

  method valor() = (puntosIniciales - self.diasLuegoDelLustrado()).max(0) // Resta los puntos, asegurando que no sea menor que 0
}
object fechaUsado{
  method today() = new Date() 
}

//Todos los Integrantes
object unGuerrero {
  var property vida = 100
  var property poder = 0
  var property tienePocaVida = true
  method modificarVida(vidaAModificar){ vida += vidaAModificar}
  method reducirVida(cantidad) {vida -= cantidad}
}
object gandalf1 {
  var property vida = 100
  var property armas = []
  method tienePocaVida() = self.vida() < 10  
  method poder() = self.poderDeArmasFinal() + vida * if(self.tienePocaVida()) 200 else 15
  method poderDeArmasFinal() = self.sumatoriaDePoderArmas() * 2 
  method sumatoriaDePoderArmas() = armas.sum({arma => arma.otorgaPoder(self)})
  method agregarArma(arma){ 
    armas.add(arma) 
  }
  method cantidadDeArmas() = (self.armas()).size()
  method modificarVida(vidaAModificar){ vida += vidaAModificar}
  method reducirVida(cantidad) {vida -= cantidad}
}
//La flecha de aluminio tiene un valor de 50 y puede variar con el tiempo.
object flechaAluminio {
  var property valor = 50
}
//La flecha de hierro otorga 70 puntos pero si están oxidadas su valor se reduce en un 50%.
object flechaHierro {
  var property oxidada = false
  const puntos = 70
  const porcentajeDeReduccionPorOxidacion = 50

  method valor() = if(self.oxidada()) self.reduccionDeValor() else puntos

  method reduccionDeValor() = (puntos * porcentajeDeReduccionPorOxidacion).div(100)
}
//La caja otorga el promedio de las flechas de más de 50 puntos, porque el resto resulta insignificante. 
object cajaFlechasNegras{
  var property listaFlechas = []

  method agregarFlechas(flecha){ listaFlechas.add(flecha) }

  method flechasConValoresMayorA() = listaFlechas.filter({flecha => flecha.valor() > 50})

  method sumaValoresDeFlechas() = (self.flechasConValoresMayorA()).sum({flecha => flecha.valor()})

  method promedioDeFechas() = (self.sumaValoresDeFlechas()).div(self.flechasConValoresMayorA().size())
}

//2.Recorriendo la Tierra Media
//Integrante 1
object lebennin {
  var property cantidadGuardias = 3
  
  method poderMinimoPorCantidadDeGuardias() = if(cantidadGuardias > 3) 1500 else 1000

  method atravesarZona(guerrero) { if(self.permiteAtravesar(guerrero)) guerrero.vida() }

  method permiteAtravesar (guerrero) = guerrero.poder() > self.poderMinimoPorCantidadDeGuardias()
}

//Integrante 2
object minasTirith {

  method permiteAtravesar(guerrero) = guerrero.cantidadDeArmas() > 0

  method atravesarZona(guerrero) { 
    if(self.permiteAtravesar(guerrero)){
      const pierdeSuVida =  guerrero.cantidadDeArmas() * 10
      guerrero.reducirVida(pierdeSuVida)
    }
  }
}

//Integrante 3
object lossarnach {
  method permiteAtravesar(guerrero) = true

  method atravesarZona(guerrero) {
    const aumentaSuVida = guerrero.cantidadDeArmas() * 2
    guerrero.modificarVida(aumentaSuVida)
  }
}

//Todos los integrantes
object caminoDeGondor1 {

  var property zonas = []
  
  method recorrerZona(zona){ zonas.add(zona) }

  method recorrido(guerrero) = zonas.all({zona => zona.permiteAtravesar(guerrero)})

  method consecuenciasDelRecorrido(guerrero){
   if (self.recorrido(guerrero)) zonas.forEach({zona => zona.atravesarZona(guerrero)})
  }
}

//3.Tom Bombadil
//Todos Los Integrantes
object tom1{
  var property vida = 0 
  const poder = 2000
  const cantidadDeArmas = 100
  
  method cantidadDeArmas() = cantidadDeArmas

  method poder() = poder 
  method modificarVida(vidaAModificar){ vida += vidaAModificar}
}

//----------------------------------------tp2------------------------------------------------------
//Arsenal
//Integrante 1
class Espada {

  var property coeficienteMultiplicativoMagico = 10

  var property magiaQueRige = elfica

  method otorgaPoder(guerrero) = coeficienteMultiplicativoMagico * magiaQueRige.poderEspada(guerrero)
}
object humana{
  var property fraccionVida = 60

  method poderEspada(guerrero) = (guerrero.vida() * fraccionVida).div(100) 
}
class Daga  inherits Espada{

  override method otorgaPoder(guerrero) = super(guerrero).div(2)
}

//Integrante 2
class Arco {
  var property tension = 40 //es igual para todos, es en kg
  var property largo = 1  //es en cm
  
  method otorgaPoder(unGuerrero) = (tension * largo).div(10)

}
class Ballesta inherits Arco {
  method guerreroUtiliza(guerrero) = guerrero.cantidadDeArmas() > 3

  method incrementoDeTension(guerrero) { tension *= if(self.guerreroUtiliza(guerrero)) 1.2  else 1.1 }

  override method otorgaPoder(guerrero) {
    self.incrementoDeTension(guerrero)
    return super(guerrero)
  }
}
//Integrante 3 
class Baculo{
  const maximoPoder = 400
  var property poderBase = 250

  //method otorgaPoder(guerrero) = if (guerrero.tienePocaVida()) maximoPoder.min(self.calculoPoder()) else poderBase

  method otorgaPoder(guerrero) = self.poderIntermedio(guerrero).min(maximoPoder)
  
  method poderIntermedio(guerrero) = poderBase * if (guerrero.tienePocaVida()) 2 else 1

  method calculoPoder() = poderBase * 2
}

class Hacha {
  var property valorFijo = 10
  var property tipoDeMadera = ruberoica 

  method otorgaPoder(guerrero) = self.valorFijo() + tipoDeMadera.poderMango(self)
}

class Ruberoica {
  var property porcentaje = 10 

  method calcularPorcentaje(hacha) = (hacha.valorFijo() * self.porcentaje()).div(100)

  method poderMango(hacha) = (self.calcularPorcentaje(hacha)).min(50)
}

object nolan {
  const property poderMango = 35

  method poderMango(hacha) = poderMango 
}

class Luduenica inherits Ruberoica{
  //const property tipoDeMadera = ruberoica

  override method poderMango(hacha) = super(hacha) + 10

}
//Sobre los Guerreros

class Maiar inherits Guerrero {

  override method tienePocaVida() = self.vida() < 10  

  override method poder() = self.poderDeArmasFinal() + vida * if(self.tienePocaVida()) 200 else 15
  
}
class Hobbit inherits Guerrero {

  override method poder() = vida + self.poderDeArmasFinal()

}

class Enano inherits Guerrero {
  var property factorPoder = 10
  method calculoAux () = vida * factorPoder + self.poderDeArmasFinal()
  override method poder() = self.calculoAux() * 0.3
}
class Elfo inherits Guerrero{
  var property pocilloMagico = 1000.randomUpTo(5000) 

  override method poder() = self.pocilloMagico().div(2)
}
class Humano inherits Guerrero{
  var property factor = 1

  method calcular() {
      armas.forEach({ arma => factor *= 1.1 }) // Aumentar el acumulador en 10% 
  }  

  override method poder() = vida * factor + self.poderDeArmasFinal()
}
object tom inherits Guerrero{
  override method cantidadDeArmas() = 100

  override method poder() = 2000
}
class Gollum inherits Hobbit{
  override method poder() = super().div(2)
}
//instancias de mango

const ruberoica = new Ruberoica()
const luduenica = new Luduenica()

//instancias de guerreros //ver si quitar armas
const gollum = new Gollum(
  vida = 80
)

const espadaFrodo = new Espada(
  coeficienteMultiplicativoMagico = 10, 
  magiaQueRige = elfica)

const frodo = new Hobbit(
  vida = 60,
  armas = [espadaFrodo]
)

const dagaGimli = new Daga(
  magiaQueRige = elfica, 
  coeficienteMultiplicativoMagico = 10)

const gimli = new Enano(
  vida = 70, armas = [dagaGimli],
  factorPoder = 3)

const arcoLegolas = new Arco(largo = 110)

const espadaLegolas = new Espada(
  coeficienteMultiplicativoMagico = 12, 
  magiaQueRige = elfica)

const legolas = new Elfo(
  vida = 80, 
  armas = [arcoLegolas,espadaLegolas])

const espadaAnduril=new Espada(
  magiaQueRige = elfica,
  coeficienteMultiplicativoMagico = 18
)
const ballestaArgorn = new Ballesta(largo = 10)

const aragorn = new Humano(
  vida = 80, 
  armas = [espadaAnduril,ballestaArgorn]
)

const espadaGlamdring = new Espada(
  magiaQueRige = elfica,
  coeficienteMultiplicativoMagico = 10
)
const baculoGandalf = new Baculo(poderBase = 400)
const gandalf = new Maiar(
  vida = 100,
  armas =[espadaGlamdring,baculoGandalf]
)
class Zona {
  var property poderMinimo = 10
  var property pierdeSuVida = 1

  method permiteAtravesar(guerrero) = guerrero.poder() >= poderMinimo

 method atravesarZona(guerrero) { 
    guerrero.reducirVida(pierdeSuVida) // Reduce la vida del guerrero sin volver a verificar si puede pasar
  }
}

//instanciamos al camino de Gondor
const caminoDeGondor = new Camino (zonas = [lebennin,minasTirith])

//instanciamos al camino de Rohan
const edoras = new Zona (poderMinimo = 300, pierdeSuVida = 50)
const bosqueDeFangorn = new Zona(poderMinimo = 50, pierdeSuVida = 10)
const caminoDeRohan = new Camino(zonas = [bosqueDeFangorn, edoras, lossarnach])

//instanciamos al camino del bosque
const caminoBosque = new Camino(zonas = [bosqueDeFangorn])

//----------------------------------------Tp 3-------------------------------------------------------------------------

class Guerrero {
  var property armas = []
  var property vida = 100
  var property poder = 0
  var property tienePocaVida = true
  var property archienemigo = gollum //el enemigo y mejor amigo los conoce el guerrero y pueden variar
  var property mejorAmigo = gandalf

  var property tactica = agil //agregar el tipo de tactica

  method agregarArma(arma){ 
    armas.add(arma) 
  }
  method poderDeArmasFinal() = self.sumatoriaDePoderArmas() * 2 

  method sumatoriaDePoderArmas() = armas.sum({arma => arma.otorgaPoder(self)})

  method cantidadDeArmas() = (self.armas()).size()

  method incrementarVida(vidaAModificar){ vida += vidaAModificar}

  method reducirVida(cantidad) {vida -= cantidad}

  method incrementarPoder(cantidad) {poder += cantidad} //incremanta el poder 

  method enfrentar(oponente) {//enfrentar oponente
   tactica.atacar(self, oponente)}

  method quitarArmaMasPoderosa() = armas.remove(self.armaMasPoderosa())

  method armaMasPoderosa() = armas.max({arma => arma.otorgaPoder(self)})

  method modificarVida(vidaAModificar){
    vida = vidaAModificar
  }

}

//Integrante 1
class Tactica {
  method calculoDeDanio(unGuerrero) = unGuerrero.poder()*0.1

  method causarDanioOponente(guerrero,oponente) {
    const danioVidaOponente = self.calculoDeDanio(guerrero)
      
    oponente.reducirVida(danioVidaOponente)
  }
  method causarmeDanio(guerrero,oponente) {
    const danioVida = self.calculoDeDanio(oponente)
    guerrero.reducirVida(danioVida)
  }

  method comenzarCombate(guerrero,oponente)

  method atacar(guerrero,oponente) {
    if (guerrero.vida() > 0) {
      self.comenzarCombate(guerrero, oponente)
    }
  }
}
/*Táctica ágil:
//Siempre tiene ventaja en la iniciativa. Es el primero en atacar. Luego recibe el ataque del oponente.
Es muy rápido para atacar, por lo tanto incrementa en 100 unidades el poder propio.*/

object agil inherits Tactica{
    
  override method comenzarCombate(guerrero,oponente){

    self.causarDanioOponente(guerrero,oponente)

    self.causarmeDanio(guerrero,oponente)

    guerrero.incrementarPoder(100)

  }
}

/*Táctica de resistencia:
Espera que ataque primero el oponente, luego ataca.
Tiene mayor resistencia al daño, por lo que se ve afectado por la mitad del poder.*/

object resistencia inherits Tactica{

  override method comenzarCombate(guerrero,oponente){
    self.causarmeDanio(guerrero,oponente)

    self.causarDanioOponente(guerrero,oponente)
      
  }

  override method causarmeDanio(guerrero,oponente) {
    const danioVida = self.calculoDeDanio(oponente).div(2) //Tiene mayor resistencia al daño, por lo que se ve afectado por la mitad del poder
    guerrero.reducirVida(danioVida)
  }
}
/*Táctica Caruso:
Cada persona que implementa esta táctica tiene un umbral de energía para el oponente.
Evalúa si el poder del enemigo es superior al umbral esperado para realizar el ataque. 
Si le conviene ataca primero y recibe la respuesta. 
En caso contrario pierde 10 unidades de vida por huir del combate.*/
class Caruso inherits Tactica{
  var property umbralEnergia = 0

  override method comenzarCombate(guerrero,oponente){

    if (oponente.poder() < umbralEnergia) { //el poder tiene que ser menor al umbral para que sea conveniente
      self.causarDanioOponente(guerrero,oponente)
            
      self.causarmeDanio(guerrero,oponente) //recibe la respuesta
            
      } else { guerrero.reducirVida(10) }
      
  }
}

/*Táctica LaCuatroTresTres
Realiza un doble ataque y evita ser atacado si tiene más de 60 unidades de vida..*/
object laCuatroTresTres inherits Tactica{

  override method comenzarCombate(guerrero,oponente){

    self.causarDanioOponente(guerrero,oponente)//doble ataque
    self.causarDanioOponente(guerrero,oponente)

    if (guerrero.vida() <= 60) self.causarmeDanio(guerrero, oponente) //si tiene mas de 60 de vida

  }
}
//Integrante 2
//Los Caminos de la Tierra Media
class Camino {
  var property zonas = []
  var property penalidades = []

  method agregarZona(zona) {
    zonas.add(zona)
  }

  method agregarPenalidad(penalidad) {
    penalidades.add(penalidad)
  }

  method puedeAtravesarTodasLasZonas(guerrero) = zonas.all({zona => zona.permiteAtravesar(guerrero)})

  // Método que aplica las consecuencias del recorrido si puede atravesar el camino
  method consecuenciasDelRecorrido(guerrero) {
    if (self.puedeAtravesarTodasLasZonas(guerrero)) {
      zonas.forEach({zona => zona.atravesarZona(guerrero)}) // Aplica las consecuencias de cada zona
    } else {
      penalidades.forEach({penalidad => penalidad.aplicar(guerrero)})
      throw new CaminoSinAtravesarleException(message = "El guerrero no puede atravesar el camino")
    }
  }
} 
class CaminoSinAtravesarleException inherits Exception {}

//Penalidades
object pierdeTodaLaVida{
  method aplicar(guerrero) = guerrero.modificarVida(0)
}

class PierdeUnaFraccionDeVida{
  var property fraccion = 0.6
  method aplicar(guerrero) = guerrero.reducirVida((guerrero.vida()*fraccion))
}

object pierdeArmaMasPoderosa {
  method aplicar(guerrero) = guerrero.quitarArmaMasPoderosa()
}

//Integrante 3
//Anillos
class Anillo{
  var property duenio = tom

  method efectoAlInvocarAnillo()

  method invocarAnillo() { 
    const duplicarVida = (100).min(duenio.vida() * 2)
    duenio.modificarVida(duplicarVida)
    self.efectoAlInvocarAnillo()
  }
}
class AnillosDeFuego inherits Anillo{
  override method efectoAlInvocarAnillo() {
    duenio.archienemigo().reducirVida(20)
  }
}
class AnillosMalditos inherits Anillo{
  override method efectoAlInvocarAnillo() {
    duenio.quitarArmaMasPoderosa()
  }
}
class AnillosDeAire inherits Anillo{
  override method efectoAlInvocarAnillo() {
    duenio.mejorAmigo().incrementarVida(30)
  }
}
object anilloUnico inherits Anillo(duenio = gollum){  
  override method efectoAlInvocarAnillo() {
    const vidaQuePierde = if (duenio.cantidadDeArmas() > 3) 20 else 30
    duenio.reducirVida(vidaQuePierde)
  } 
}


