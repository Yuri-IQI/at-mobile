import 'q12.dart';
import 'q13.dart';

void main() {
  int tamanhoVet1 = int.parse(loopNumero('Digite o tamanho do primeiro vetor: '));
  int tamanhoVet2 = int.parse(loopNumero('Digite o tamanho do segundo vetor: '));

  List<int> vetor1 = [];
  List<int> vetor2 = [];

  for (int i = 0; i < tamanhoVet1; i++) {
    addToVetor(vetor1, 'Digite um número para adicionar ao primeiro vetor: ');
  }

  for (int i = 0; i < tamanhoVet2; i++) {
    addToVetor(vetor2, 'Digite um número para adicionar ao segundo vetor: ');
  }

  vetor1.sort();
  vetor2.sort();

  print('Vetor 1 ordenado: $vetor1');
  print('Vetor 2 ordenado: $vetor2');

  List<int> vetor3 = [];
  gerarVetor3(vetor1, vetor2, vetor3);

  print('Vetor 3: $vetor3');
}

void gerarVetor3(List<int> vetor1, List<int> vetor2, List<int> vetor3) {
  int idV1 = 0;
  int idV2 = 0;

  var indices = adicionarElementosComIndices(vetor1, vetor2, vetor3, idV1, idV2);
  idV1 = indices[0];
  idV2 = indices[1];

  adcionarSobra(vetor1, vetor3, idV1);
  adcionarSobra(vetor2, vetor3, idV2);
}

List<int> adicionarElementosComIndices(List<int> vetor1, List<int> vetor2, List<int> vetor3, int idV1, int idV2) {
  if (idV1 >= vetor1.length || idV2 >= vetor2.length) {
    return [idV1, idV2];
  }

  if (vetor1[idV1] < vetor2[idV2]) {
    vetor3.add(vetor1[idV1]);
    idV1++;
  } else {
    vetor3.add(vetor2[idV2]);
    idV2++;
  }

  if (idV1 < vetor1.length && idV2 < vetor2.length) {
    return adicionarElementosComIndices(vetor1, vetor2, vetor3, idV1, idV2);
  }

  return [idV1, idV2];
}

void adcionarSobra(List<int> origem, List<int> destino, int id) {
  if (id < origem.length) {
    destino.add(origem[id]);
    id++;
    
    adcionarSobra(origem, destino, id);
  }
}