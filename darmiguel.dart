import 'dart:io';
import 'dart:math';

class Vehiculo {
  String marca;
  String modelo;
  //constructor
  Vehiculo(this.marca, this.modelo);

  void info() {
    print(
      'el vehiculo de la marca ${this.marca} \n es el modelo ${this.modelo}',
    );
  }
}

class Auto extends Vehiculo {
  int velocidadmax;
  int aceleracion;
  int manejo;
  int velociactual;

  Auto(
    this.velocidadmax,
    this.aceleracion,
    this.manejo,
    String marca,
    String modelo,
    this.velociactual,
  ) : super(marca, modelo);

  void me_aceleracion() {
    if ((this.velociactual + this.aceleracion) < this.velocidadmax) {
      this.velociactual = this.velociactual + this.aceleracion;
      print('El carro ${this.modelo} acelero ${this.velociactual} km/h');
    } else {
      this.velociactual = velocidadmax;
      print('El carro ${this.modelo} permanece en ${this.velociactual} km/h');
    }
  }

  void me_frenar() {
    if (this.velociactual >= 30) {
      this.velociactual = this.velociactual - 30;
      print('el carro ${this.modelo} freno su velocidad es de ${this.velociactual}');
    } else {
      this.velociactual = 0;
      print('el carro ${this.modelo} freno su velocidad es de ${this.velociactual}');
    }
  }

  void cal_dist(valor) {
    var tiempo = valor / this.velocidadmax;
    if (tiempo >= 1) {
      print(
        'el tiempo de recorrido es de ${tiempo.toInt()} horas y ${((tiempo - tiempo.toInt()) * 60).round()} minutos',
      );
    } else {
      print('el tiempo de recorrido es de ${tiempo * 60}  minutos');
    }
  }
}
void recta(carros, x){
  for(int x = 0; x< carros.length; x++){
    carros[x].me_aceleracion();
    carros[x].cal_dist(x);
    
  }
}
void curva(carros, x){
  for(int x = 0; x< carros.length; x++){
    if(carros[x].manejo <5){
      carros[x].me_frenar();
      carros[x].me_frenar();
      carros[x].cal_dist(x);
    }else{
      carros[x].me_frenar();
      carros[x].cal_dist(x);
    }
  }
}

void main() {
  //proces
  var ale = Random();
  int ganador = 0;
  List<Auto> carros = [];
  print('cuantos carros van a participar');
  String? input = stdin.readLineSync() ??'0';
  int? cantidad = int.tryParse(input);
  for(int x = 1 ; x <= (cantidad ?? 0) ; x++ ){
      print('escribe el modelo del carro numero ${x}');
      String? modelo = stdin.readLineSync();
      print('escribe la marca del carro numero ${x}');
      String? marca = stdin.readLineSync();
      print('escribe que velocidad maxima tiene el carro numero ${x}');
      input = stdin.readLineSync() ?? "0";
      int? velmax = int.tryParse(input);
      print('escribe la aceleracion de el carro numero ${x}');
      input = stdin.readLineSync() ?? "0";
      int? aceleracion = int.tryParse(input);
      print('escribe de 1 al 10 que tan bien se maneja el carro numero ${x}');
      input = stdin.readLineSync() ?? '0';
      int? manejo = int.tryParse(input);
      carros.add(Auto(velmax ?? 0, aceleracion ?? 0, manejo ?? 0, marca ?? '0', modelo ?? '0', 0));
  }
  print('escriba el trayecto en kilometros');
  input = stdin.readLineSync() ?? '0';
  int distancia = int.tryParse(input) ?? 1;
  int restante = distancia;
  print('inicio la carrera');
  for(int x = 0 ; x< carros.length; x++){
    carros[x].me_aceleracion();
  }
  for(int x = 0 ; x <= (distancia / 10); x++){
    //se genera numero aleatorio
    int aleatorio = ale.nextInt(10);
    if(aleatorio < 5){
      print('van en una recta');
      recta(carros, restante );
    }else{
      print('van en una curva');
      curva(carros, restante);
    }
    restante = restante-10;
    int maxvelo = 0;
    for(int x = 0 ; x< carros.length ; x++){
      if(carros[x].velociactual > maxvelo){
        ganador = x;
        maxvelo = carros[x].velociactual;
      }
    }
    print('el carro que va ganando es el ${carros[ganador].modelo}');
    
  }
}
