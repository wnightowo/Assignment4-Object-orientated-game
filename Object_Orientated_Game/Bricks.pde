class Brick
{
  PVector position;
  float w = 150;
  float h = 25;
  float speedX;
  boolean touchingPlayer = false;
  int collisionType = 0; // 0 = none, 1 = top, 2 = side

  Brick(float y, int layerCount)
  {
    // speed is chosen when this brick is created
    float startingSpeed = 3;
    float extraSpeed = layerCount * 0.2;
    float speed = startingSpeed + extraSpeed;

    // Limit the speed 
    if (speed > 7){
      speed = 7;
    }

    if (random(1)< 0.5){
      // start left and move right.
      position = new PVector(-w, y);
      speedX = speed;
    } else{
      // start right and move left.
      position = new PVector(width, y);
      speedX = -speed;
    }
  }

  void move(){
    position.x += speedX;
  }

  void stop(){
    speedX = 0;
  }

  boolean landedOnTop(Player p, float oldBottom){
    float newBottom = p.position.y + p.h;
    float brickTop = position.y;

    boolean overlapX = p.position.x + p.w > position.x
      && p.position.x < position.x + w;
    boolean movingDown = p.speedY > 0;
    boolean wasAbove = oldBottom <= brickTop;
    boolean reachedTop = newBottom >= brickTop;

    return overlapX && movingDown && wasAbove && reachedTop;
  }

  boolean hitSide(Player p, float oldBrickX){
    // The player does not move sideways in this version.
    float playerLeft = p.position.x;
    float playerRight = p.position.x + p.w;
    float oldBrickRight = oldBrickX + w;

    // Was the brick outside the player before this frame?
    boolean cameFromLeft = oldBrickRight <= playerLeft;
    boolean cameFromRight = oldBrickX >= playerRight;
    boolean enteredFromSide = cameFromLeft || cameFromRight;

    return enteredFromSide && touches(p);
  }

  boolean touches(Player p){
    // First check the left and right edges.
    float playerLeft = p.position.x;
    float playerRight = p.position.x + p.w;
    float brickLeft = position.x;
    float brickRight = position.x + w;

    boolean overlapX = playerRight > brickLeft && playerLeft < brickRight;

    // Then check the top and bottom edges.
    float playerTop = p.position.y;
    float playerBottom = p.position.y + p.h;
    float brickTop = position.y;
    float brickBottom = position.y + h;

    boolean overlapY = playerBottom > brickTop && playerTop < brickBottom;

    return overlapX && overlapY;
  }

  void display(){
    fill(185, 95, 80);
    // Orange shows overlap that has not been classified yet.
    if (touchingPlayer){
      fill(255, 180, 60);
    }
    // Keep the first result visible until this brick leaves the screen.
    if (collisionType == 1){
      fill(80, 200, 110);
    } else if (collisionType == 2){
      fill(255, 80, 80);
    }
    stroke(130, 65, 55);
    rect(position.x, position.y, w, h);
    noStroke();
  }
}
