import 'dart:io';
import 'dart:mirrors';

/**Una compañía de seguros esta abriendo un depto. de finanzas y estableció un programa para captar
clientes, que consiste en lo siguiente: Si el monto por el que se efectúa la fianza es menor que $50
000 la cuota a pagar será por el 3% del monto, y si el monto es mayor que $50 000 la cuota a pagar
será el 2% del monto. La compañia desea determinar cual será la cuota que debe pagar un cliente. */

void main(List<String> args) {

  // Definicicion de variable
  String teclado = "";
  double monto, couta, porcentaje;

  //Entrada Algoritmo
  print("Ingrese el monto de su fianza: ");
  teclado = stdin.readLineSync() ?? "";
  monto = double.parse(teclado);
  
  //Proceso Algoritmo
  porcentaje = 0.03 ;
  if(monto >= 50000){
    porcentaje = 0.02;
  }

  couta = monto * porcentaje;

  //Salida Algoritmo
  print("La cuota a pagar por su fianza de $monto es: $couta");
}