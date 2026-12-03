class Brick
{
  PVector position;
  float w = 150;
  float h = 25;
  float speedX;
  boolean touchingPlayer = false;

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
    // Temporary visual check for the first part of collision detection.
    if (touchingPlayer){
      fill(255, 80, 80);
    }
    stroke(130, 65, 55);
    rect(position.x, position.y, w, h);
    noStroke();
  }
}
