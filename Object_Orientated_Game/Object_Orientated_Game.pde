
Player player;
Brick movingBrick;
ArrayList<Brick> bricks; // reserved for the later stacking

float floorY = 340;
int layers =0;
boolean started = false;
boolean spaceHeld = false;

void setup(){
  size(400, 400);
  noStroke();
  textAlign(CENTER, CENTER);
  bricks = new ArrayList<Brick>();
  player = new Player(185, floorY - 56);
  movingBrick = new Brick(floorY - 25, layers);
  println("SPACE: start/jump");
  println("Jump on top of bricks, avoid getting pushed off");
}

void draw(){
  if (started){
    updateGame();
  }

  background(150, 210, 245);

  // background and ground.
  fill(255);
  ellipse(90, 100, 100, 35);
  ellipse(300, 140, 110, 40);
  fill(90, 150, 100);
  rect(0, floorY, width, height -floorY);

  movingBrick.display();
  player.display();

  
  fill(30);
  textSize(24);
  text("Layers: " + layers, width/2, 30);

  String message = "SPACE to jump";
  if (!started){
    message = "Press SPACE to start";
  } else if (player.falling){
    message = "Game over";
  }
  textSize(18);
  text(message, width/2, 65);
}

void updateGame(){
    // Save positions before movement to find which edge was crossed
    float oldBottom = player.position.y + player.h;
    float oldBrickX = movingBrick.position.x;
    player.move();

    // After a side hit, only animate the player's fall
    if (player.falling){
      return;
    }
    movingBrick.move();

    // replace a brick after it has crossed
    boolean passedRight = movingBrick.position.x > width;
    boolean passedLeft = movingBrick.position.x + movingBrick.w < 0;
    
    if (passedRight || passedLeft){
      movingBrick = new Brick(floorY - 25, layers);
      oldBrickX = movingBrick.position.x;
    }

    // Challenge 1: check overlap after both objects have moved.
    movingBrick.touchingPlayer = movingBrick.touches(player);
    // Check top first so landing is not counted as side hit
    // stopped brick remains as the player's standing surface
    if (movingBrick.collisionType == 0){
      if (movingBrick.landedOnTop(player, oldBottom)){
        movingBrick.collisionType = 1;
        movingBrick.stop();
        player.land(movingBrick.position.y);
        layers += 1;
      } else if (movingBrick.hitSide(player, oldBrickX)){
        movingBrick.collisionType = 2;
        player.startFall(movingBrick.speedX);
        movingBrick.stop();
      }
    }
}

void keyPressed(){
  if (key == ' '&& !spaceHeld){
    spaceHeld = true;
    
    if (!started){
      started = true;
    } else{
      player.jump();
    }
  }
}

void keyReleased(){
  
  if (key == ' '){
    spaceHeld = false;
    
  }
}
