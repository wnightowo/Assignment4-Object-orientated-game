class Brick
{
  PVector position;
  float w = 150;
  float h = 25;
  float speedX;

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

  

  void display(){
    fill(185, 95, 80);
    stroke(130, 65, 55);
    rect(position.x, position.y, w, h);
    noStroke();
  }
}
