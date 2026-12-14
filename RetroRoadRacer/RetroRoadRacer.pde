RoadLine[]roadLines=new RoadLine[8];
ArrayList<ObstacleCar> obstacles=new ArrayList<ObstacleCar>();
PlayerCar player;

float horizonY=140;
float roadCenterX=200;
float roadTopWidth=40;
float roadBottomWidth=380;
int spawnInterval=1500;
int lastSpawnTime;

final int PLAYING=0;
final int WIN=1;
final int LOSE=2;
int gameState=PLAYING;
float travelDistance=0;
float trackLength=3000;
float forwardSpeed=100;
float finishViewDistance=400;

void setup() {
  size(400,400);
  frameRate(60);
  resetGame();
}

void resetGame() {
  // Rebuild the initial scene and reset all race variables.
  player = new PlayerCar();
  obstacles.clear();
  for (int i = 0; i < roadLines.length; i++) {
    roadLines[i] = new RoadLine(float(i) / roadLines.length);
  }
  travelDistance = 0;
  lastSpawnTime = millis();
  gameState = PLAYING;
}

void draw() {
  if (gameState == PLAYING) {
    updateRace();
  }
  drawRoad();
  for (int i = 0; i <roadLines.length; i++) {
    roadLines[i].display();
  }
  drawFinishLine();
  // Draw distant obstacles first and the player last.
  for (int i = obstacles.size()-1; i>= 0; i--) {
    obstacles.get(i).display();
  }
  player.display();
  drawProgressBar();
  if (gameState != PLAYING) {
    drawResult();
  }
}

void updateRace() {
  // Advance the race at a nominal rate of 60 updates per second.
  travelDistance = min(trackLength, travelDistance + forwardSpeed / 60.0);
  for (int i = 0; i < roadLines.length; i++) {
    roadLines[i].update();
  }
  player.update();
  updateObstacles();
  // A collision takes priority over finishing on the same frame.
  if (gameState == PLAYING && travelDistance >= trackLength) {
    gameState = WIN;
  }
}

void updateObstacles() {
  // Stop new traffic when the finish line becomes visible.
  if (trackLength - travelDistance>finishViewDistance &&
      millis() - lastSpawnTime>=spawnInterval) {
    obstacles.add(new ObstacleCar(random(-0.8, 0.8)));
    lastSpawnTime=millis();
  }
  // Iterate backwards so removing an object does not skip the next one.
  for (int i = obstacles.size() - 1; i >= 0; i--) {
    ObstacleCar obstacle = obstacles.get(i);
    obstacle.update();
    if (obstacle.isOffScreen()) {
      obstacles.remove(i);
    } else if (obstacle.hits(player)) {
      gameState = LOSE;
    }
  }
}

void drawProgressBar() {
  float progress = constrain(travelDistance / trackLength, 0, 1);
  noStroke();
  fill(52, 87, 125);
  rect(20, 20, 360, 10);
  fill(243, 206, 84);
  rect(20, 20, 360 * progress, 10);
}

void drawFinishLine() {
  float remaining = trackLength - travelDistance;
  if (remaining > finishViewDistance) return;
  float approach = 1 - constrain(remaining / finishViewDistance, 0, 1);
  float finishY = map(approach, 0, 1, horizonY, player.position.y);
  float bandHeight = map(approach, 0, 1, 4, 18);
  // Draw two rows of checkerboard tiles using the road width at each edge.
  noStroke();
  for (int row = 0; row < 2; row++) {
    float y1 = finishY + row * bandHeight / 2;
    float y2 = y1 + bandHeight / 2;
    float w1 = roadWidthAt(y1);
    float w2 = roadWidthAt(y2);
    float left1 = roadCenterX - w1 / 2;
    float left2 = roadCenterX - w2 / 2;
    for (int col = 0; col < 10; col++) {
      if ((row + col) % 2 == 0) fill(255);
      else fill(25);
      quad(left1 + w1 * col / 10, y1,
           left1 + w1 * (col + 1) / 10, y1,
           left2 + w2 * (col + 1) / 10, y2,
           left2 + w2 * col / 10, y2);
    }
  }
}

void drawResult() {
  // Use a single result screen and exactly two text call sites.
  noStroke();
  fill(15, 25, 35, 220);
  rect(0, 0, width, height);
  String resultMessage;
  if (gameState == WIN) {
    resultMessage = "YOU WIN";
    stroke(105, 220, 145);
    strokeWeight(9);
    line(172, 130, 192, 150);
    line(192, 150, 232, 105);
  } else {
    resultMessage = "GAME OVER";
    stroke(240, 95, 95);
    strokeWeight(9);
    line(176, 110, 224, 158);
    line(224, 110, 176, 158);
  }
  noStroke();
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(30);
  text(resultMessage, width / 2, 210);
  textSize(16);
  text("Press R to restart", width / 2, 260);
}

void keyPressed() {
  if (gameState != PLAYING && (key == 'r' || key == 'R')) {
    resetGame();
  }
}

// Return the road width at a given screen height.
float roadWidthAt(float y) {
  float fraction = constrain((y - horizonY) / (height - horizonY), 0, 1);
  return map(fraction, 0, 1, roadTopWidth, roadBottomWidth);
}

void drawRoad() {
  // Restore the default rectangle mode for all objects.
  rectMode(CORNER);
  background(100, 156, 225);
  noStroke();
  fill(85, 156, 67);
  rect(0, horizonY, width, height - horizonY);
  float topLeft = roadCenterX - roadTopWidth / 2;
  float topRight = roadCenterX + roadTopWidth / 2;
  float bottomLeft = roadCenterX - roadBottomWidth / 2;
  float bottomRight = roadCenterX + roadBottomWidth / 2;
  fill(68, 75, 80);
  quad(topLeft, horizonY, topRight, horizonY,
       bottomRight, height, bottomLeft, height);
  fill(255);
  quad(topLeft, horizonY, topLeft + 2, horizonY,
       bottomLeft + 6, height, bottomLeft, height);
  quad(topRight - 2, horizonY, topRight, horizonY,
       bottomRight, height, bottomRight - 6, height);
}
