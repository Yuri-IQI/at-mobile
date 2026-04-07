import 'dart:io';

void main() {
  String numero = loopNumero('Digite um número inteiro: ');

  List<String> digitos = numero.split('');
  String numeroInvertido = digitos.reversed.join('');
  print('Número invertido: $numeroInvertido');
}


String loopNumero(String? prompt) {
  stdout.write(prompt ?? 'Digite um número inteiro: ');
  String? numStr = stdin.readLineSync();

  if (numStr != null && isInteiro(numStr)) {
    return numStr;
  }

  return loopNumero(prompt);
}

bool isInteiro(String str) {
  return RegExp(r'^[+-]?\d+$').hasMatch(str);
}