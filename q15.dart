import 'q12.dart';
import 'q20.dart';

void main() {
  int quantidadeBois = int.parse(loopNumero('Digite a quantidade de bois: '));

  List<Boi> bois = [];
  for (int i = 0; i < quantidadeBois; i++) {
    String numero = loopNumero('Digite o número do boi: ');
    double peso = double.parse(loopNumero('Digite o peso do boi: '));

    bois.add(Boi(numero, peso));
  }

  limparTerminal();
  loopBusca(bois);
}

void loopBusca(List<Boi> bois) {
  print('-------------------------------');
  print('Busca por peso dos bois');

  int pesoMin = int.parse(loopNumero('Digite o peso mínimo: '));
  int pesoMax = int.parse(loopNumero('Digite o peso máximo: '));

  List<Boi> boisEncontrados = bois.where((b) => b.peso >= pesoMin && b.peso <= pesoMax).toList();
  
  print('Bois encontrados: ');
  for (var boi in boisEncontrados) {
    print('Número: ${boi.numero}, Peso: ${boi.peso}');
  }

  loopBusca(bois);
}

class Boi {
  String numero;
  double peso;

  Boi(this.numero, this.peso);
}