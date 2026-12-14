class ObstacleCar {
  PVector position;
  float depth = 0;
  float speed = 0.006;
  float roadOffset;
  float carSize = 6;

  ObstacleCar(float startOffset) {
    roadOffset = startOffset;
    position = new PVector(roadCenterX, horizonY);
    calculateProjection();
  }

  void update() {
    depth += speed;
    calculateProjection();
  }

  void calculateProjection() {
    // Use the same curved perspective as the road markings.
    float perspective = depth * depth;
    position.y = map(perspective, 0, 1, horizonY, height);
    carSize = map(constrain(perspective, 0, 1), 0, 1, 6, 50);
    // Keep the car within the road at its narrowest occupied height.
    float availableOffset = (roadWidthAt(position.y - carSize / 2) - carSize) / 2;
    position.x = roadCenterX + roadOffset * availableOffset;
  }

  boolean isOffScreen() {
    return position.y - carSize / 2 >= height;
  }

  boolean hits(PlayerCar other) {
    // AABB collision: both horizontal and vertical ranges must overlap.
    boolean overlapX = abs(position.x - other.position.x) < (carSize + other.carWidth) / 2;
    boolean overlapY = abs(position.y - other.position.y) < (carSize + other.carHeight) / 2;
    return overlapX && overlapY;
  }

  void display() {
    float x = position.x;
    float y = position.y;
    float s = carSize / 50;
    noStroke();
    fill(25);
    rect(x - 25 * s, y - 18 * s, 10 * s, 36 * s);
    rect(x + 15 * s, y - 18 * s, 10 * s, 36 * s);
    fill(220, 89, 89);
    rect(x - 16 * s, y - 25 * s, 32 * s, 50 * s);
    fill(32, 60, 87);
    rect(x - 11 * s, y - 17 * s, 22 * s, 14 * s);
    fill(255, 205, 180);
    rect(x - 12 * s, y + 14 * s, 8 * s, 7 * s);
    rect(x + 4 * s, y + 14 * s, 8 * s, 7 * s);
  }
}
