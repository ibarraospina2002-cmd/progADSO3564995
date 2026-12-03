
import 'dart:io';

void main(List<String> args) {
//El gobierno colombiano desea reforestar un bosque que mide determinado número de hectáreas. Si la
//superficie del terreno excede a 1 millón de metros cuadrados, entonces decidirá sembrar de la sig. manera:
//porcentaje de la superficie del bosque Tipo de árbol
//70% Pino 20% Roble 10% Cedro
//Si la superficie del terreno es menor o igual a un millón de metros cuadrados, entonces decidirá 
//sembrar de la sig. manera:
//Porcentaje de la superficie del bosque Tipo de árbol
//50% Pino 30% Roble 20% Cedro
//El gobierno desea saber el numero de pinos, robles y cedros que tendrá que sembrar en el bosque, si se sabe 
//que en 10 metros cuadrados caben 8 pinos, en 15 metros cuadrados caben 15 robles y en 18 metros cuadrados
//caben 10 cedros. También se sabe que una hectárea equivale a 10 mil metros cuadrados.

  //Definicion de Variables
  String teclado = "";
  double hectareas, superficie;
  double areaPino, areaRoble, areaCedro;
  double cantidadPinos, cantidadRobles, cantidadCedros;

  //Entrada Algoritmo
  print("Ingrese el numero de hectareas del bosque: ");
  teclado = stdin.readLineSync() ?? "";
  hectareas = double.parse(teclado);

  //Proceso Algoritmo
  superficie = hectareas * 10000;

  if(superficie > 1000000){
    areaPino = superficie * 0.70;
    areaRoble = superficie * 0.20;
    areaCedro = superficie * 0.10;
  }else{
    areaPino = superficie * 0.50;
    areaRoble = superficie * 0.30;
    areaCedro = superficie * 0.20;
  }

  cantidadPinos = (areaPino / 10) * 8;
  cantidadRobles = (areaRoble / 15) * 15;
  cantidadCedros = (areaCedro / 18) * 10;

  //Salida Algoritmo
  print("La superficie del bosque es: $superficie metros cuadrados");
  print("La cantidad de pinos que se deben sembrar es: ${cantidadPinos.toStringAsFixed(0)}");
  print("La cantidad de robles que se deben sembrar es: ${cantidadRobles.toStringAsFixed(0)}");
  print("La cantidad de cedros que se deben sembrar es: ${cantidadCedros.toStringAsFixed(0)}");

}
