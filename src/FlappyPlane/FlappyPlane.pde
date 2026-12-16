// Osha Furness
MenuButton MPlb;
MenuButton MCob;
MenuButton MQub;

MenuButton CUpb;
MenuButton CLeb;
MenuButton CDob;
MenuButton CRib;

Player P1;

Obstacles[] birds;
int numBirds = 5;

MenuButton[] mainButtons;
int mainSelectedIndex = 0;

MenuButton[] controlButtons;
int controlSelectedIndex = 0;


int[] secretCode = {0, 0, 0, 0, 1, 1, 0, 1}; // 0 = Up, 1 = Down
int codeProgress = 0;
boolean hardMode = false;

int gameState = 0;
PImage birdImg;


int score = 0;
int highScore = 0;

int upKey = 'W';
int leftKey = 'A';
int downKey = 'S';
int rightKey = 'D';

boolean waitingForKey = false;

void setup() {
  size(1500, 750);
  birdImg = loadImage("birb3.png");

  MPlb = new MenuButton(width/2, height/2, "Start");
  MCob = new MenuButton(width/2, height/2 + 100, "Controls");
  MQub = new MenuButton(width/2, height/2 + 200, "Quit");

  CUpb = new MenuButton(width/2, height - 500, "Up");
  CLeb = new MenuButton(width/2, height - 400, "Left");
  CDob = new MenuButton(width/2, height - 300, "Down");
  CRib = new MenuButton(width/2, height - 200, "Right");

  P1 = new Player();

  birds = new Obstacles[numBirds];
  for (int i = 0; i < birds.length; i++) {
    birds[i] = new Obstacles(birdImg);
  }

  mainButtons = new MenuButton[] {
    MPlb,
    MCob,
    MQub,
  };

  controlButtons = new MenuButton[] {
    CUpb,
    CLeb,
    CDob,
    CRib,
  };

  updateMMSelect();
  updateCSelect();
}
//Enda Tong
void draw() {
  background(#D3F8FF);

  if (gameState == 0) {
    drawMMenu();
  } else if (gameState == 2) {
    drawPlay();
  } else if (gameState == 3) {
    drawControls();
  } else if (gameState == 4) {
    drawEndScreen();
  }

  if (gameState == 2) {
    P1.update();
    for (int i = 0; i < birds.length; i++) {


      if (birds[i].update()) {
        score += hardMode ? 20 : 10;
        if (score > highScore) highScore = score;
      }

      if (hardMode) {
        if (birds[i].update()) {
          score += 20;
          if (score > highScore) highScore = score;
        }
      }


      if (P1.x + P1.w > birds[i].x &&
        P1.x < birds[i].x + birds[i].w &&
        P1.y + P1.h > birds[i].y &&
        P1.y < birds[i].y + birds[i].h) {

        gameState = 4;
        break;
      }
    }
  }
}

void resetGame() {
  score = 0;
  P1.x = 100;
  P1.y = height / 2;
  P1.isUp = false;
  P1.isDown = false;
  P1.isLeft = false;
  P1.isRight = false;

  for (int i = 0; i < birds.length; i++) {
    birds[i].resetObstacle();
  }
}

void drawMMenu() {
  if (hardMode) {
    background(#8B0000);
  } else {
    background(#D3F8FF);
  }
  
  MPlb.display();
  MCob.display();
  MQub.display();

  fill(hardMode ? 255 : 0);
  textAlign(CENTER);
  textSize(32);
  text("High Score: " + highScore, width/2, height/2 - 120);
  
  if (hardMode) {
    text("HARD MODE ACTIVE", width/2, height/2 - 165);
  } else {
    textSize(100);
    text("Flappy Plane", width/2, height/2 - 200);
  }
}

//enda tong finished
void drawPlay() {
  if (hardMode) {
    background(#B22222); // Red background in Hard Mode
  } else {
    background(#3A61D3); // Normal blue background
  }

  P1.display();
  for (int i = 0; i < birds.length; i++) {
    birds[i].display();
  }

  fill(255);
  textAlign(LEFT, TOP);
  textSize(36);
  text("Score: " + score, 30, 30);

  if (hardMode) {
    textSize(24);
    text("HARD MODE", 30, 75);
  }
}

void drawControls() {
  background(#3AD399);
  fill(0);
  textAlign(CENTER);
  textSize(75);
  text("Controls", width/2, height/8);

  CUpb.label = "Up: " + (waitingForKey && controlSelectedIndex == 0 ? "..." : getKeyName(upKey));
  CLeb.label = "Left: " + (waitingForKey && controlSelectedIndex == 1 ? "..." : getKeyName(leftKey));
  CDob.label = "Down: " + (waitingForKey && controlSelectedIndex == 2 ? "..." : getKeyName(downKey));
  CRib.label = "Right: " + (waitingForKey && controlSelectedIndex == 3 ? "..." : getKeyName(rightKey));

  for (int i = 0; i < controlButtons.length; i++) {
    controlButtons[i].display();
  }

  textSize(24);
  if (waitingForKey) {
    text("Press any key to bind...", width/2, height - 80);
  } else {
    text("Press ENTER to rebind | ESC for Main Menu", width/2, height - 80);
  }
}

String getKeyName(int k) {
  if (k == UP) return "UP ARROW";
  if (k == DOWN) return "DOWN ARROW";
  if (k == LEFT) return "LEFT ARROW";
  if (k == RIGHT) return "RIGHT ARROW";
  if (k == ' ') return "SPACE";
  return str((char)k);
}

// Jaxon peterson
void drawEndScreen() {
  background(#D33A3A);
  fill(255);
  textAlign(CENTER, CENTER);

  textSize(120);
  text("GAME OVER", width/2, height/3 - 40);

  textSize(48);
  text("Final Score: " + score, width/2, height/2);
  text("High Score: " + highScore, width/2, height/2 + 65);

  textSize(32);
  text("Press SPACE or ENTER to Play Again", width/2, height/2 + 170);
  text("Press M for Main Menu", width/2, height/2 + 220);
}

void keyPressed() {
  if (key == ESC) {
    key = 0;
    waitingForKey = false;
    resetGame();
    gameState = 0;
    return;
  }

  int k = (key == CODED) ? keyCode : Character.toUpperCase(key);

  if (gameState == 0) {
    if (k == downKey || k == DOWN) {
      mainSelectedIndex = (mainSelectedIndex + 1) % mainButtons.length;
      updateMMSelect();
      checkSecretCode(1); // 1 represents Down
    } else if (k == upKey || k == UP) {
      mainSelectedIndex = (mainSelectedIndex - 1 + mainButtons.length) % mainButtons.length;
      updateMMSelect();
      checkSecretCode(0); // 0 represents Up
    }
    if (keyCode == ENTER || key == ' ') {
      if (mainSelectedIndex == 0) {
        resetGame();
        gameState = 2;
      } else if (mainSelectedIndex == 1) {
        gameState = 3;
      } else if (mainSelectedIndex == 2) {
        exit();
      }
    }
  } else if (gameState == 2) {
    setPlayerKey(true);
  } else if (gameState == 3) {
    if (waitingForKey) {
      if (controlSelectedIndex == 0) upKey = k;
      else if (controlSelectedIndex == 1) leftKey = k;
      else if (controlSelectedIndex == 2) downKey = k;
      else if (controlSelectedIndex == 3) rightKey = k;

      waitingForKey = false;
    } else {
      if (k == downKey || k == DOWN) {
        controlSelectedIndex = (controlSelectedIndex + 1) % controlButtons.length;
        updateCSelect();
      } else if (k == upKey || k == UP) {
        controlSelectedIndex = (controlSelectedIndex - 1 + controlButtons.length) % controlButtons.length;
        updateCSelect();
      } else if (keyCode == ENTER || key == ' ') {
        waitingForKey = true;
      }
    }
  } else if (gameState == 4) {
    if (keyCode == ENTER || key == ' ') {
      resetGame();
      gameState = 2;
    } else if (key == 'm' || key == 'M') {
      resetGame();
      gameState = 0;
    }
  }
}

void checkSecretCode(int dir) {
  if (dir == secretCode[codeProgress]) {
    codeProgress++;
    
    // Check if the full 8-step sequence is complete
    if (codeProgress == secretCode.length) {
      hardMode = !hardMode;
      codeProgress = 0;     // Reset so it can be toggled again
    }
  } else {
    codeProgress = (dir == secretCode[0]) ? 1 : 0;
  }
}

void updateMMSelect() {
  for (int i = 0; i < mainButtons.length; i++) {
    mainButtons[i].selected = (i == mainSelectedIndex);
  }
}

void updateCSelect() {
  for (int i = 0; i < controlButtons.length; i++) {
    controlButtons[i].selected = (i == controlSelectedIndex);
  }
}

void keyReleased() {
  if (gameState == 2) {
    setPlayerKey(false);
  }
}

void setPlayerKey(boolean pressed) {
  int k = (key == CODED) ? keyCode : Character.toUpperCase(key);
  P1.setMove(k, pressed);
}
