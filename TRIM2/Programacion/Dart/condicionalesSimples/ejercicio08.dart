import 'dart:io';

/**Dada la duración en minutos de una llamada calcular el costo, considerando:
• Hasta tres minutos el costo es 600
• Por encima de tres minutos es 600 más 150 por cada minuto adicional a los tres primeros.*/

void main(List<String> args) {

  //Definicion de Variable
  String teclado = "";
  double costo, minutos;

  //Entrada Algoritmo
  print("Ingrese la duración de la llamada:");
  teclado = stdin.readLineSync() ?? "";
  minutos = double.parse(teclado);

  //Proceso Algoritmo
  costo = 600;
  if(minutos >= 3){
    costo = 600 + (minutos - 3) * 150;
  }
  //Salida Algoritmo
  print("El costo de la llamada de $minutos es: $costo");
}