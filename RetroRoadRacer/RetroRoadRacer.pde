RoadLine[] roadLines = new RoadLine[8];
ArrayList<ObstacleCar> obstacles = new ArrayList<ObstacleCar>();
PlayerCar player;

float horizonY = 140;
float roadCenterX = 200;
float roadTopWidth = 40;
float roadBottomWidth = 380;
int spawnInterval = 1500;
int lastSpawnTime;
boolean collided = false;

void setup() {
  size(400, 400);
  frameRate(60);
  //Create evenly spaced road markings.
  for (int i= 0; i < roadLines.length; i++) {
    float startDepth = float(i) / roadLines.length;
    roadLines[i] = new RoadLine(startDepth);
  }
  player = new PlayerCar();
  lastSpawnTime = millis();
}

void draw() {
  drawRoad();
  // Freeze the simulation on contact. Full game states come in Challenge 3.
  if (!collided) {
    //Update every road marking.
    for (int i =0; i<roadLines.length; i++) {
      roadLines[i].update();
    }
    player.update();
    updateObstacles();
  }
  //Display every road marking.
  for (int i =0; i<roadLines.length; i++) {
    roadLines[i].display();
  }
  // Older obstacles are closer, so draw them after distant ones.
  for (int i =obstacles.size() - 1; i >= 0; i--) {
    obstacles.get(i).display();
  }
  player.display();
  if (collided) {
    // Temporary graphical collision feedback; no text calls needed.
    noFill();
    stroke(230, 60, 60);
    strokeWeight(6);
    rect(3, 3, width - 6, height - 6);
    noStroke();
  }
}

void updateObstacles() {
  if (millis()-lastSpawnTime >= spawnInterval) {
    obstacles.add(new ObstacleCar(random(-0.8, 0.8)));
    lastSpawnTime = millis();
  }
  // Iterate backwards so removing an object does not skip the next one.
  for (int i = obstacles.size() - 1; i >= 0; i--) {
    ObstacleCar obstacle = obstacles.get(i);
    obstacle.update();
    if (obstacle.isOffScreen()) {
      obstacles.remove(i);
    } else if (obstacle.hits(player)) {
      collided = true;
    }
  }
}

// Return the road width at a given screen height.
float roadWidthAt(float y) {
  float fraction = constrain((y - horizonY) / (height - horizonY), 0, 1);
  return map(fraction, 0, 1, roadTopWidth, roadBottomWidth);
}

void drawRoad() {
  // Draw the sky.
  background(100, 156, 225);
  // Draw the grass.
  noStroke();
  fill(85, 156, 67);
  rect(0, horizonY, width, height - horizonY);
  // Calculate the four corners of the road.
  float topLeft = roadCenterX - roadTopWidth / 2;
  float topRight = roadCenterX + roadTopWidth / 2;
  float bottomLeft = roadCenterX - roadBottomWidth / 2;
  float bottomRight = roadCenterX + roadBottomWidth / 2;
  // Draw a trapezoid to simulate road perspective.
  fill(68, 75, 80);
  quad(topLeft, horizonY, topRight, horizonY,
       bottomRight, height, bottomLeft, height);
  // Draw the white road edges.
  fill(255);
  quad(topLeft, horizonY, topLeft + 2, horizonY,
       bottomLeft + 6, height, bottomLeft, height);
  quad(topRight - 2, horizonY, topRight, horizonY,
       bottomRight, height, bottomRight - 6, height);
}
