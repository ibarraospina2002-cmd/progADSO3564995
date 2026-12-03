/*En un supermercado se hace una promoción, mediante la cual el cliente obtiene un descuento
dependiendo de un número que se escoge al azar. Si el numero escogido es menor que 74 el
descuento es del 15% sobre el total de la compra, si es mayor o igual a 74 el descuento es del 20%.
Obtener cuánto dinero se le descuenta.*/

import 'dart:io';
import 'dart:math';

void main(List<String> args) {
  //1. DEFINICION DE VBLES
  String teclado = "";
  int numero_azar;
  double total_compra, descuento, porcentaje_desc;

  //2. ENTRADA ALGORITMO 
  print("Ingrese el total de la compra: ");
  teclado = stdin.readLineSync() ?? "";
  total_compra = double.parse(teclado);

  numero_azar = Random().nextInt(100);
  print("Su número al azar es: $numero_azar");

  //3. PROCESO 
  porcentaje_desc = 0.15;
  if (numero_azar >= 74) {
    porcentaje_desc = 0.20;
  }

  descuento = total_compra * porcentaje_desc;

  //4. SALIDA 
  print("El total de descuento es: $descuento");
}