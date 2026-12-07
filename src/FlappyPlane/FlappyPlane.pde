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
        score += 10;
        if (score > highScore) {
          highScore = score;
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
  background(#D3F8FF);
  MPlb.display();
  MCob.display();
  MQub.display();


  fill(0);
  textAlign(CENTER);
  textSize(32);
  text("High Score: " + highScore, width/2, height/2 - 120);
}
//enda tong finished
void drawPlay() {
  background(#3A61D3);
  P1.display();
  for (int i = 0; i < birds.length; i++) {
    birds[i].display();
  }


  fill(255);
  textAlign(LEFT, TOP);
  textSize(36);
  text("Score: " + score, 30, 30);
}

void drawControls() {
  background(#3AD399);
  fill(0);
  textAlign(CENTER);
  textSize(75);
  text("Controls", width/2, height/8);

  for (int i = 0; i < controlButtons.length; i++) {
    controlButtons[i].display();
  }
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
    resetGame();
    gameState = 0;
    return;
  }

  if (gameState == 0) {
    if ((key == CODED && keyCode == DOWN) || key == 's' || key == 'S') {
      mainSelectedIndex = (mainSelectedIndex + 1) % mainButtons.length;
      updateMMSelect();
    } else if ((key == CODED && keyCode == UP) || key == 'w' || key == 'W') {
      mainSelectedIndex = (mainSelectedIndex - 1 + mainButtons.length) % mainButtons.length;
      updateMMSelect();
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
    if ((key == CODED && keyCode == DOWN) || key == 's' || key == 'S') {
      controlSelectedIndex = (controlSelectedIndex + 1) % controlButtons.length;
      updateCSelect();
    } else if ((key == CODED && keyCode == UP) || key == 'w' || key == 'W') {
      controlSelectedIndex = (controlSelectedIndex - 1 + controlButtons.length) % controlButtons.length;
      updateCSelect();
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
// Jaxon peterson finished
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
  if (key == CODED) {
    P1.setMove(keyCode, pressed);
  } else {
    P1.setMove(key, pressed);
  }
}
