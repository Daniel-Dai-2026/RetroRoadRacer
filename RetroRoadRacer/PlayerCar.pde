class PlayerCar {
  PVector position;
  PVector velocity;
  PVector acceleration;
  float carWidth = 50;
  float carHeight = 50;
  float maxSpeed = 6;
  float moveForce = 0.5;

  PlayerCar() {
    position = new PVector(200, 350);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  void update() {
    // Apply horizontal acceleration while a movement key is held.
    acceleration.x = 0;
    if (keyPressed) {
      if (key == 'a' || key == 'A' || (key == CODED && keyCode == LEFT)) {
        acceleration.x = -moveForce;
      } else if (key == 'd' || key == 'D' || (key == CODED && keyCode == RIGHT)) {
        acceleration.x = moveForce;
      }
    }
    // Slow down gradually when there is no input.
    if (acceleration.x == 0) {
      velocity.x *= 0.8;
      if (abs(velocity.x) < 0.05) velocity.x = 0;
    }
    velocity.add(acceleration);
    velocity.x = constrain(velocity.x, -maxSpeed, maxSpeed);
    position.add(velocity);

    // Use the narrower road at the front of the car, including edge padding.
    float frontY = position.y - carHeight / 2;
    float halfRange = roadWidthAt(frontY) / 2 - carWidth / 2 - 6;
    float minX = roadCenterX - halfRange;
    float maxX = roadCenterX + halfRange;
    if (position.x < minX||position.x>maxX) {
      position.x =constrain(position.x,minX,maxX);
      velocity.x = 0;
    }
  }

  void display() {
    float x = position.x;
    float y = position.y;
    noStroke();
    fill(25);
    rect(x - 25, y - 18, 10, 36);
    rect(x + 15, y - 18, 10, 36);
    fill(67, 140, 230);
    rect(x - 16, y - 25, 32, 50);
    fill(32, 60, 87);
    rect(x - 11, y - 17, 22, 14);
    fill(217, 230, 244);
    rect(x - 24, y + 14, 48, 7);
  }
}
