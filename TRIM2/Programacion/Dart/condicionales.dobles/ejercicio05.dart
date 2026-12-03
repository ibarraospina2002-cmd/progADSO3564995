
import 'dart:io';

void main(List<String> args) {
//Un cliente ordena cierta cantidad de brochas de cerda y rodillos; las brochas de cerda tienen un 20% de
//descuento y los rodillos un 15% de descuento. Los datos que se tienen por cada tipo de artículo son: 
//la cantidad pedida y el precio unitario. Además, si se paga de contado todo tiene un descuento del 7%.
//Elaborar un programa que calcule y muestre en pantalla el costo total de la orden, tanto para el pago 
//de contado como para el caso de pago de crédito. Para el caso de pago de contado el usuario ingresa 1, 
//para pago a crédito el usuario ingresa 2.

  //Definicion de Variables
  String teclado = "";
  double cantidadBrochas, precioBrochas, cantidadRodillos, precioRodillos;
  double subtotalBrochas, subtotalRodillos;
  double descuentoBrochas, descuentoRodillos;
  double totalBrochas, totalRodillos, totalOrden;
  double descuentoContado, totalPagar;
  int tipoPago;

  //Entrada Algoritmo
  print("Ingrese la cantidad de brochas de cerda: ");
  teclado = stdin.readLineSync() ?? "";
  cantidadBrochas = double.parse(teclado);

  print("Ingrese el precio unitario de las brochas: ");
  teclado = stdin.readLineSync() ?? "";
  precioBrochas = double.parse(teclado);

  print("Ingrese la cantidad de rodillos: ");
  teclado = stdin.readLineSync() ?? "";
  cantidadRodillos = double.parse(teclado);

  print("Ingrese el precio unitario de los rodillos: ");
  teclado = stdin.readLineSync() ?? "";
  precioRodillos = double.parse(teclado);

  print("Ingrese el tipo de pago (1. Contado / 2. Credito): ");
  teclado = stdin.readLineSync() ?? "";
  tipoPago = int.parse(teclado);

  //Proceso Algoritmo

  subtotalBrochas = cantidadBrochas * precioBrochas;
  descuentoBrochas = subtotalBrochas * 0.20;
  totalBrochas = subtotalBrochas - descuentoBrochas;

  subtotalRodillos = cantidadRodillos * precioRodillos;
  descuentoRodillos = subtotalRodillos * 0.15;
  totalRodillos = subtotalRodillos - descuentoRodillos;

  totalOrden = totalBrochas + totalRodillos;

  if(tipoPago == 1){
    descuentoContado = totalOrden * 0.07;
    totalPagar = totalOrden - descuentoContado;

    print("El descuento por pago de contado es: $descuentoContado");
    print("El total a pagar de contado es: $totalPagar");

  }else if(tipoPago == 2){
    totalPagar = totalOrden;

    print("El total a pagar a credito es: $totalPagar");

  }else{
    print("Tipo de pago no valido. Ingrese 1 o 2.");
  }

  //Salida Algoritmo
  print("El total de las brochas con descuento es: $totalBrochas");
  print("El total de los rodillos con descuento es: $totalRodillos");
  print("El costo total de la orden es: $totalOrden");

}
