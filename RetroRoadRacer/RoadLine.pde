class RoadLine {

  float depth;
  float speed = 0.006;

  PVector position;

  float lineWidth;
  float lineLength;

  // Constructor
  RoadLine(float startDepth) {
    depth = startDepth;

    position = new PVector(roadCenterX, horizonY);

    lineWidth = 1;
    lineLength = 2;
  }

  // Update the road marking.
  void update() {

    // Move the marking towards the player.
    depth += speed;

    // Return to the horizon after leaving the screen.
    if (depth >= 1) {
      depth -= 1;
    }

    // Use a curved progression for perspective.
    float perspective = depth * depth;

    // Calculate the screen position.
    position.x = roadCenterX;
    position.y = map(perspective, 0, 1,
                     horizonY, height);

    // Increase the size as the marking approaches.
    lineWidth = map(perspective, 0, 1, 1, 10);
    lineLength = map(perspective, 0, 1, 2, 30);
  }

  // Display the road marking.
  void display() {
    noStroke();
    fill(255);

    rect(position.x - lineWidth / 2,
         position.y,
         lineWidth,
         lineLength);
  }
}
