import 'dart:io';


void main() {
  List<List<String>> mapa = [
    ['■', '■', '■', '■', '■', '■', '■', '■', '■', '■', '■', '■'],
    ['■', 'E', ' ', '■', ' ', '■', ' ', ' ', ' ', '■', ' ', '■'],
    ['■', ' ', ' ', '■', ' ', '■', '■', ' ', '■', '■', ' ', '■'],
    ['■', ' ', ' ', ' ', ' ', ' ', '■', ' ', ' ', ' ', ' ', '■'],
    ['■', '■', '■', ' ', ' ', ' ', '■', '■', '■', '■', ' ', '■'],
    ['■', ' ', ' ', ' ', ' ', ' ', ' ', '■', ' ', '■', ' ', '■'],
    ['■', ' ', ' ', '■', ' ', '■', ' ', '■', ' ', '■', 'S', '■'],
    ['■', ' ', ' ', ' ', ' ', '■', ' ', '■', ' ', '■', ' ', '■'],
    ['■', ' ', '■', ' ', '■', '■', '■', '■', ' ', '■', ' ', '■'],
    ['■', ' ', '■', ' ', ' ', ' ', ' ', '■', ' ', '■', ' ', '■'],
    ['■', ' ', '■', '■', '■', '■', ' ', '■', ' ', ' ', ' ', '■'],
    ['■', ' ', ' ', '■', ' ', ' ', ' ', ' ', ' ', '■', ' ', '■'],
    ['■', '■', '■', '■', '■', '■', '■', '■', '■', '■', '■', '■'],
  ];

  List<int> pos = [0, 0];
  for (int i = 0; i < mapa.length; i++) {
    for (int j = 0; j < mapa[i].length; j++) {
      if (mapa[i][j] == 'E') {
        pos = [i, j];
        break;
      }
    }
  }

  while (true) {
    imprimirMapa(mapa, pos[0], pos[1]);

    print('\nUse WASD para se mover (ou 0 para sair):');
    String? movimento = stdin.readLineSync();

    if (movimento == '0') break;

    update(mapa, movimento, pos);

    if (mapa[pos[0]][pos[1]] == 'S') {
      print('Você chegou ao objetivo!');
      break;
    }
  }
}

void imprimirMapa(List<List<String>> mapa, int playerX, int playerY) {
  limparTerminal();

  for (int i = 0; i < mapa.length; i++) {
    for (int j = 0; j < mapa[i].length; j++) {
      if (i == playerX && j == playerY) {
        stdout.write('P ');
      } else {
        stdout.write('${mapa[i][j]} ');
      }
    }
    print('');
  }
}

bool update(List<List<String>> mapa, String? movimento, List<int> pos) {
  int x = pos[0];
  int y = pos[1];

  int novoX = x;
  int novoY = y;

  if (movimento == 'w') novoX--;
  else if (movimento == 's') novoX++;
  else if (movimento == 'a') novoY--;
  else if (movimento == 'd') novoY++;

  if (mapa[novoX][novoY] != '■') {
    pos[0] = novoX;
    pos[1] = novoY;
    return true;
  }

  return false;
}

limparTerminal() {
  print('\x1B[2J\x1B[0;0H');
}