import 'dart:io';

void main() {
  List<Professor> professores = [];
  loopCadastro(professores);

  imprimirLista(professores);
  imprimirMedias(professores);
}

void imprimirLista(List<Professor> professores) {
  print('\nLista de Professores:');
  for (var professor in professores) {
    double salarioBruto = professor.horasMes * HORA_AULA;
    double salarioLiquido = professor.sexo.toUpperCase() == 'M' 
      ? salarioBruto - (salarioBruto * 0.10) 
      : salarioBruto - (salarioBruto * 0.05);

    professor.salarioLiquido = salarioLiquido;

    print('------------------------------');
    print('Código: ${professor.codigo}, Nome: ${professor.nome}, Sexo: ${professor.sexo}, Salário Bruto: ${salarioBruto.toStringAsFixed(2)}, Salário Líquido: ${salarioLiquido.toStringAsFixed(2)}');
    print('------------------------------');
  }
  print('\n');
}

void imprimirMedias(List<Professor> professores) {
  List<Professor> homens = professores.where((p) => p.sexo.toUpperCase() == 'M').toList();
  List<Professor> mulheres = professores.where((p) => p.sexo.toUpperCase() == 'F').toList();

  double mediaHomens = homens.isNotEmpty 
    ? homens.map((p) => p.salarioLiquido ?? 0).reduce((a, b) => a + b) / homens.length 
    : 0;
  double mediaMulheres = mulheres.isNotEmpty 
    ? mulheres.map((p) => p.salarioLiquido ?? 0).reduce((a, b) => a + b) / mulheres.length 
    : 0;
  
  print('Média salarial dos professores do sexo masculino: ${mediaHomens.toStringAsFixed(2)}');
  print('Média salarial dos professores do sexo feminino: ${mediaMulheres.toStringAsFixed(2)}');
}

void loopCadastro(List<Professor> professores) {
  stdout.write('Digite o código do professor (ou "9999" para encerrar): ');
  String? codigo = stdin.readLineSync();

  if (codigo == '9999') {
    return;
  }

  stdout.write('Digite o nome do professor: ');
  String? nome = stdin.readLineSync();

  stdout.write('Digite o sexo do professor (M/F): ');
  String? sexoInput = stdin.readLineSync();

  double horasMes = loopHoras();

  Professor professor = Professor(codigo ?? '', nome ?? '', sexoInput ?? '', horasMes);
  professores.add(professor);

  loopCadastro(professores);
}

double loopHoras() {
  stdout.write('Digite o número de horas de aulas dadas no mês: ');
  String? horasMesStr = stdin.readLineSync();

  if ((horasMesStr != null) && isDouble(horasMesStr)) {
    return double.parse(horasMesStr);
  }

  print('Entrada inválida!');
  return loopHoras();
}

const HORA_AULA = 12.30;

class Professor {
  String codigo;
  String nome;
  String sexo;
  double horasMes;
  double? salarioLiquido;

  Professor(this.codigo, this.nome, this.sexo, this.horasMes);
}

bool isDouble(String str) {
  return RegExp(r'^[+]?\d+(\.*\d*)?$').hasMatch(str);
}