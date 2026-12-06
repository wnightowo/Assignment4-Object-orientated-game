class Player
{
  PVector position;
  float w = 30;
  float h = 56;
  float speedY = 0;
  float speedX = 0;
  float standingY; // ground or the top of stopped brick
  boolean falling = false;
  boolean onGround = true;
  int squashFrames = 0;

  Player(float x, float y){
    position = new PVector(x, y);
    standingY = y + h;
  }

  boolean hasFallenOffScreen(){
    return falling && position.y + cameraY > height;
  }

  void move(){
    // Stop updating once player has fallen out of view.
    if (hasFallenOffScreen()){
      return;
    }
    position.x += speedX;
    
    if (squashFrames > 0){
      squashFrames -= 1;
    }

    if (!onGround){
      // gravity changes the speed, then the speed changes the position.
      speedY += 0.5;
      position.y += speedY;

      // A side hit disables landing so player falls out of view.
      float feetY = position.y +h;
      if (!falling && speedY >= 0 && feetY >= standingY){
        land(standingY);
      }
    }
  }

  void jump(){
    if (onGround && !falling){
      speedY = -10;
      onGround = false;
      squashFrames = 7;
    }
  }

  void land(float topY){
    standingY = topY;
    position.y = topY - h;
    speedY = 0;
    onGround = true;
    squashFrames = 8;
  }

  void startFall(float brickSpeed){
    falling = true;
    onGround = false;
    speedY = 0;
    squashFrames = 0;

    // brick pushes player in its own direction.
    if (brickSpeed > 0){
      speedX = 4;
    } else {
      speedX = -4;
    }
  }

  void display(){
    float bodyWidth = w;
    float bodyHeight = h - 20;

    if (squashFrames > 0){
      bodyWidth = 38;
      bodyHeight = 26;
    }

    // keep the feet still when changing the body shape
    float feetY = position.y + h;
    float centerX = position.x + w / 2;
    float bodyX = centerX - bodyWidth / 2;
    float bodyY = feetY - bodyHeight;
    fill(255, 190, 80);
    rect(bodyX, bodyY, bodyWidth, bodyHeight);

    //head
    float headY = bodyY - 10;
    fill(255, 225, 180);
    ellipse(centerX, headY, 20, 20);
  }
}
