import 'q12.dart';

void main() {
  int tamanho = int.parse(loopNumero('Digite o tamanho do vetor: '));

  List<int> vetor = [];
  for (int i = 0; i < tamanho; i++) {
    addToVetor(vetor, 'Digite um número para adicionar ao vetor: ');
  }

  Map<int, int> frequenciaMap = Map<int, int>();

  for (var elmt in vetor) {
    frequenciaMap[elmt] = (frequenciaMap[elmt] ?? 0) + 1;
  }

  for (var entry in frequenciaMap.entries) {
    print('Número ${entry.key} se repete ${entry.value} ${entry.value == 1 ? 'vez' : 'vezes'}');
  }
}

void addToVetor(List<int> vetor, String? prompt) {
  int numero = int.parse(loopNumero(prompt ?? 'Digite um número para adicionar ao vetor: '));

  vetor.add(numero);
}