class Restart
{
  float x = 120;
  float y = 200;
  float w = 160;
  float h = 50;

  boolean mouseInside(){
    //check if mouse is hovering in button
    boolean insideX = mouseX >= x && mouseX <= x + w;
    boolean insideY = mouseY >= y && mouseY <= y + h;
    return insideX && insideY;
  }

  void display(){
    fill(100, 170, 230);
    if (mouseInside()){
      fill(140, 200, 255);
    }
    noStroke();
    rect(x, y, w, h);
  }

  void click(){
    if (mouseInside()){
      resetGame();
    }
  }

  void resetGame(){
    // reset scene and score to starting values.
    floorY = 340;
    cameraY = 0;
    layers = 0;

    // remove old stack and create a new player
    bricks.clear();
    player = new Player(185, floorY - 56);

    // Create first brick using new player's standing height.
    createBrick();

    // release space before jumping again.
    spaceHeld = keyPressed && key == ' ';
    started = true;
  }
}
