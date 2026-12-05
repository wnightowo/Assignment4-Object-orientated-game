
Player player;
Brick movingBrick;
Restart restartButton;
ArrayList<Brick> bricks; // All the bricks the player has landed on.

float floorY = 340;
float cameraY = 0; // Drawing offset, world positions stay unchanged.
int layers =0;
boolean started = false;
boolean spaceHeld = false;

void setup(){
  size(400, 400);
  noStroke();
  textAlign(CENTER, CENTER);
  bricks = new ArrayList<Brick>();
  restartButton = new Restart();
  player = new Player(185, floorY - 56);
  createBrick();
  println("SPACE: start/jump");
  println("Jump on top of bricks, avoid getting pushed off");
}

void createBrick(){
  // Place the new brick one layer above current standing surface
  float nextBrickY = player.standingY - 25;
  movingBrick = new Brick(nextBrickY, layers);
}

void draw(){
  if (started){
    updateGame();
  }

  background(150, 210, 245);

  // Move the whole scene together including ground and old bricks
  pushMatrix();
  translate(0, cameraY);

  // background and ground.
  fill(255);
  ellipse(90, 100, 100, 35);
  ellipse(300, 140, 110, 40);
  fill(90, 150, 100);
  rect(0, floorY, width, height -floorY);

  // stopped bricks are drawn but never moved again
  for (int i = 0; i < bricks.size(); i++){
    Brick stoppedBrick = bricks.get(i);
    stoppedBrick.display();
  }
  movingBrick.display();
  player.display();
  popMatrix();

  // text is outside the camera transformation
  fill(30);
  textSize(24);
  text("Layers: " + layers, width/2, 30);

  String message = "SPACE to jump";
  float messageX = width/2;
  float messageY = 65;
  if (!started){
    message = "Press SPACE to start";
  } else if (player.falling){
    message = "Game over";
  }

  // Show button after falling animation has finished.
  if (player.falling && player.position.y + cameraY > height){
    restartButton.display();
    message = "RESTART";
    messageX = restartButton.x + restartButton.w/2;
    messageY = restartButton.y + restartButton.h/2;
  }
  fill(30);
  textSize(18);
  text(message, messageX, messageY);
}

void updateGame(){
    // Save positions before movement to find which edge was crossed
    float oldBottom = player.position.y + player.h;
    float oldBrickX = movingBrick.position.x;
    player.move();

    // animate player's fall
    if (player.falling){
      return;
    }
    movingBrick.move();

    // replace a brick after it has crossed
    boolean passedRight = movingBrick.position.x > width;
    boolean passedLeft = movingBrick.position.x + movingBrick.w < 0;
    
    if (passedRight || passedLeft){
      createBrick();
      oldBrickX = movingBrick.position.x;
    }

    movingBrick.touchingPlayer = movingBrick.touches(player);
    // Check top first so landing is not counted as side hit
    // stopped brick remains as player's standing surface
    if (movingBrick.collisionType == 0){
      if (movingBrick.landedOnTop(player, oldBottom)){
        movingBrick.collisionType = 1;
        movingBrick.stop();
        player.land(movingBrick.position.y);
        bricks.add(movingBrick);
        layers += 1;
        createBrick();
      } else if (movingBrick.hitSide(player, oldBrickX)){
        movingBrick.collisionType = 2;
        player.startFall(movingBrick.speedX);
        movingBrick.stop();
      }
    }

    // follow upward, keep camera still while player falls.
    float playerScreenY = player.position.y + cameraY;
    if (!player.falling && playerScreenY < 150){
      cameraY = 150 - player.position.y;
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

void mousePressed(){
  // ignore clicks before game ends
  if (player.falling && player.position.y + cameraY > height){
    restartButton.click();
  }
}
