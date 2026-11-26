import 'dart:io';

void main(List<String> args) {
  /*
  El jefe de un almacén de ropa, pone una promoción en sus trajes por un período de tres días para
  sus clientes, de tal manera que si un cliente ordena un traje se captura el modelo del traje y el precio
  unitario. Si el cliente ordena tres o más trajes se le hace un descuento del 17%, si no se le cobra al
  precio normal.
  */
  
  // 1. Definicion VBLES
  int cantTrajes; 
  double precioTotal, descuento, precioUnitario, subtotal;
  String traje, teclado="";

  // 2. Entrada
  print("ingrese un modelo de traje");
  traje = stdin.readLineSync() ??"";
  print("ingrese le valor unitario");
  teclado = stdin.readLineSync() ?? "";
  precioUnitario = double.parse(teclado);
  print("ingrese la cantidad de trajes");
  teclado = stdin.readLineSync() ?? "";
  cantTrajes = int.parse(teclado);

  // 3.Porceso
  descuento = 0;
  subtotal = cantTrajes * precioUnitario;  //subtotal
  if (cantTrajes >= 3) {
    descuento = subtotal * 0.17; // 17% del subtotal
  }
  precioTotal = subtotal - descuento;

  // 4 Salida
  print("El precio total de la compra es: $precioTotal");
  print("Se aplico un descuento de: $descuento");
}