class Player
{
  PVector position;
  float w = 30;
  float h = 56;
  float speedY = 0;
  boolean onGround = true;
  int squashFrames = 0;

  Player(float x, float y){
    position = new PVector(x, y);
  }

  void move(){
    
    if (squashFrames > 0){
      squashFrames -= 1;
    }

    if (!onGround){
      // gravity changes the speed, then the speed changes the position.
      speedY += 0.5;
      position.y += speedY;

      // basic ground limit 
      float feetY = position.y +h;
      if (feetY >= floorY){
        position.y =floorY - h;
        speedY = 0;
        onGround= true;
        squashFrames = 8;
      }
    }
  }

  void jump(){
    if (onGround){
      speedY = -10;
      onGround = false;
      squashFrames = 7;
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
