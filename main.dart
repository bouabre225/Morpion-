import 'dart:io';

//Class joueur
class Player {
  final String name;
  final String symbol;

  Player(this.name, this.symbol);
}

//Class Board
class Board {
  List<List<String>> grid = List.generate(3, (_) => List.filled(3, ' '));

  void afficherGrille() {
    print("\n    0   1   2");
    for (int i = 0; i < 3; i++) {
      print("$i   ${grid[i][0]} | ${grid[i][1]} | ${grid[i][2]}");
      if (i < 2) print("   -----------");
    }
    print("");
  }

  bool playMove(int row, int col, String symbol) {
    if (row < 0 || row > 2 || col < 0 || col > 2) return false;
    if (grid[row][col] != ' ') return false;

    grid[row][col] = symbol;
    return true;
  }

  String? checkWinner() {
    // lignes
    for (int i = 0; i < 3; i++) {
      if (grid[i][0] != ' ' &&
          grid[i][0] == grid[i][1] &&
          grid[i][1] == grid[i][2]) {
        return grid[i][0];
      }
    }

    // colonnes
    for (int i = 0; i < 3; i++) {
      if (grid[0][i] != ' ' &&
          grid[0][i] == grid[1][i] &&
          grid[1][i] == grid[2][i]) {
        return grid[0][i];
      }
    }

    // diagonales
    if (grid[0][0] != ' ' &&
        grid[0][0] == grid[1][1] &&
        grid[1][1] == grid[2][2]) {
      return grid[0][0];
    }

    if (grid[0][2] != ' ' &&
        grid[0][2] == grid[1][1] &&
        grid[1][1] == grid[2][0]) {
      return grid[0][2];
    }

    return null;
  }

  bool isFull() {
    for (var row in grid) {
      if (row.contains(' ')) return false;
    }
    return true;
  }

  void clearScreen() {
    print('\x1B[2J\x1B[0;0H'); // efface proprement et remet le curseur en haut
  }
}

//Class Jeu
class Game {
  final Player p1;
  final Player p2;
  final Board board = Board();

  Game(this.p1, this.p2);

  void start() {
    Player current = p1;

    board.clearScreen();
    board.afficherGrille();

    while (true) {
      print("${current.name} (${current.symbol}), entrez 'ligne colonne' : ");
      String? input = stdin.readLineSync();
      if (input == null) continue;

      List<String> parts = input.trim().split(RegExp(r'\s+'));
      if (parts.length != 2) {
        print("Format invalide (ex: 1 2)");
        continue;
      }

      int row = int.tryParse(parts[0]) ?? -1;
      int col = int.tryParse(parts[1]) ?? -1;

      if (!board.playMove(row, col, current.symbol)) {
        print("Coup invalide.");
        continue;
      }

      board.clearScreen();
      board.afficherGrille();

      var winner = board.checkWinner();
      if (winner != null) {
        print("${current.name} gagne !");
        break;
      }

      if (board.isFull()) {
        print("Match nul !");
        break;
      }

      current = (current == p1) ? p2 : p1;
    }
  }
}

//Le Menu
void menu() {
  Board board = new Board();
  while (true) {
    print('');
    print("======= MORPION =======");
    print('');
    print("1 - Jouer");
    print("2 - Quitter");
    print('');
    stdout.write("Choix : ");
    String? choix = stdin.readLineSync();

    if (choix == '1') {
      Player p1 = Player("Joueur 1", "X");
      Player p2 = Player("Joueur 2", "O");

      Game game = Game(p1, p2);
      game.start();
    } else if (choix == '2') {
      print("À bientôt !");
      exit(0);
    } else {
      print("Choix invalide.");
      sleep(Duration(seconds: 1));
      board.clearScreen();
    }
  }
}


void main() {
  menu();
}
