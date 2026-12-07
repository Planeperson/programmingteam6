// Osha Furness

class MenuButton {
  // Member Variable
  boolean selected;

  int x, y, w, h;

  color c1;
  color c2;
  
  String label;

  // Constructor
  MenuButton(int x, int y, String label) {
    this.x = x;
    this.y = y;
    this.label = label;
    w = 300;
    h = 75;
    c1 = color(175);
    c2 = color(50);
    selected = false;
  }

  // Member Methods
  
  void display() {
    if (selected) {
    fill(c2);
  } else {
    fill(c1);
    }
    rectMode(CENTER);
    rect(x, y, w, h);
    
    fill(selected ? 255 : 0);
    textAlign(CENTER, CENTER);
    textSize(28);
    text(label, x, y);
  }

  void move() {
  }
}
