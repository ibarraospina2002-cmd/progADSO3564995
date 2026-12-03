import 'dart:io';

void main(List<String> args) {
  /*
  Calcular el total que una persona debe pagar en un almacén, si el precio de cada llanta es de $80000
  si se compran menos de 5 llantas y de $70000 si se compran 5 o más.
  */

  // 1 Definicion VBLS
  String teclado ="";
  int cantidadLlantas;
  double precioUnitario, total;

  // 2 Entrada
  print("Cuantas llantas desea comprar");
  teclado = stdin.readLineSync() ??"";
  cantidadLlantas = int.parse(teclado);

  // 3 Proceso
  precioUnitario = 80000;
  if(cantidadLlantas >= 5) {
    precioUnitario = 70000;
  }

  total = cantidadLlantas * precioUnitario;

  // 4 Salida
  print("El total a pagar por $cantidadLlantas llantas es: $total");
}