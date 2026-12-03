import 'dart:io';

void main(List<String> args) {
/**Una empresa de bienes raíces ofrece casas de interés social, bajo las siguientes condiciones: Si los ingresos del
comprador son mayores o iguales a $800000 la cuota inicial será del 15% del costo de la casa y el resto se
distribuirá en pagos mensuales, a pagar en diez años. Si los ingresos del comprador son inferiores a de $800000
la cuota inicial será del 30% del costo de la casa y el resto se distribuirá en pagos mensuales a pagar en 7 años.
La empresa quiere saber cuanto debe pagar un comprador por concepto de cuota inicial y cuanto por cada
pago mensual ingresando el valor de la casa.*/

  //Definicion de Variables
  String teclado = "";
  double ingresos, valorCasa, porcenInicial, cuotaInicial, pagMensual;
  int years;

  //Entrada Algoritmo
  print("Ingrese los ingresos del comprador: ");
  teclado = stdin.readLineSync() ?? "";
  ingresos = double.parse(teclado);
  print("Ingrese el valor de la casa: ");
  teclado  = stdin.readLineSync() ?? "";
  valorCasa = double.parse(teclado);

  //Proceso Algoritmo
  if(ingresos >= 80000){
    porcenInicial = 0.15;
    years = 10;
  }else{
    porcenInicial = 0.30;
    years = 7;
  }

  cuotaInicial = valorCasa * porcenInicial;
  pagMensual = (valorCasa - cuotaInicial) / (years *12);

  //Salida Algoritmo
  print("La cuota inicial de la casa es: $cuotaInicial");
  print("El pago mensual durante $years años es: $pagMensual");
}