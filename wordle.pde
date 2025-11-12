String[] DICT;
String target;
char[][] grid = new char[6][5];
int row = 0;
boolean finished = false;
String message = "";

void setup() {
  size(500, 700);
  DICT = loadStrings("wordleWordsGithub.txt");
  target = DICT[(int)random(DICT.length)].toUpperCase();
  textAlign(CENTER, CENTER);
  textSize(32);
}

void draw() {
  background(20);
  drawGrid();
  fill(255);
  text(message, width/2, height - 50);
}

void keyPressed() {
  if (finished) {
    if (key == 'r' || key == 'R') restart();
    return;
  }

  if (key >= 'a' && key <= 'z' || key >= 'A' && key <= 'Z') {
    if (grid[row][4] == 0) {
      for (int i = 0; i < 5; i++) {
        if (grid[row][i] == 0) {
          grid[row][i] = Character.toUpperCase(key);
          break;
        }
      }
    }
  } else if (key == BACKSPACE) {
    for (int i = 4; i >= 0; i--) {
      if (grid[row][i] != 0) {
        grid[row][i] = 0;
        break;
      }
    }
  } else if (key == ENTER || key == RETURN) {
    String guess = rowString(row);
    if (guess.length() == 5) {
      if (isValid(guess)) {
        message = "";
        if (guess.equals(target)) {
          finished = true;
          message = "You got it! The word was " + target;
        } else if (row == 5) {
          finished = true;
          message = "Out of tries! The word was " + target;
        } else {
          row++;
        }
      } else {
        message = "Not in word list";
      }
    }
  }
}

boolean isValid(String guess) {
  for (String w : DICT) {
    if (w.equalsIgnoreCase(guess)) return true;
  }
  return false;
}

String rowString(int r) {
  String s = "";
  for (int i = 0; i < 5; i++) if (grid[r][i] != 0) s += grid[r][i];
  return s;
}

void drawGrid() {
  int cell = 80;
  int startX = width/2 - (cell*5)/2;
  int startY = 100;
  for (int r = 0; r < 6; r++) {
    for (int c = 0; c < 5; c++) {
      int x = startX + c*cell;
      int y = startY + r*cell;
      stroke(100);
      noFill();
      rect(x, y, cell-5, cell-5);
      if (grid[r][c] != 0) {
        fill(255);
        text(grid[r][c], x + (cell-5)/2, y + (cell-5)/2);
      }
    }
  }
}

void restart() {
  for (int r = 0; r < 6; r++) for (int c = 0; c < 5; c++) grid[r][c] = 0;
  row = 0;
  finished = false;
  message = "";
  target = DICT[(int)random(DICT.length)].toUpperCase();
}
