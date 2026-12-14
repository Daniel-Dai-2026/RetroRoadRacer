class RoadLine {
  float depth;
  float speed = 0.006;
  PVector position;
  float lineWidth;
  float lineLength;

  RoadLine(float startDepth) {
    depth = startDepth;
    position = new PVector(roadCenterX, horizonY);
    calculateProjection();
  }

  void update() {
    depth += speed;
    if (depth >= 1) {
      depth -= 1;
    }
    calculateProjection();
  }

  void calculateProjection() {
    float perspective = depth * depth;
    position.x = roadCenterX;
    position.y = map(perspective, 0, 1, horizonY, height);
    lineWidth = map(perspective, 0, 1, 1, 10);
    lineLength = map(perspective, 0, 1, 2, 30);
  }

  void display() {
    noStroke();
    fill(255);
    rect(position.x - lineWidth / 2, position.y, lineWidth, lineLength);
  }
}
