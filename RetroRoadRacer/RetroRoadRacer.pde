RoadLine[] roadLines=new RoadLine[8];
float horizonY=140;
float roadCenterX=200;
float roadTopWidth=40;
float roadBottomWidth = 380;

void setup(){
  size(400, 400);
  frameRate(60);
  //Create evenly spaced road markings.
  for (int i=0;i<roadLines.length;i++){
    float startDepth = float(i)/roadLines.length;
    roadLines[i]=new RoadLine(startDepth);
  }
}

void draw() {
  drawRoad();

  //Update and display every road marking.
  for(int i=0;i<roadLines.length;i++){
    roadLines[i].update();
    roadLines[i].display();
  }
}

void drawRoad() {
  // Draw the sky.
  background(100, 156, 225);
  // Draw the grass.
  noStroke();
  fill(85,156,67);
  rect(0,horizonY,width,height-horizonY);

  // Calculate the four corners of the road.
  float topLeft=roadCenterX-roadTopWidth/2;
  float topRight=roadCenterX+roadTopWidth/2;
  float bottomLeft=roadCenterX-roadBottomWidth/2;
  float bottomRight=roadCenterX+roadBottomWidth/2;
  // Draw a trapezoid to simulate road perspective.
  fill(68, 75, 80);
  quad(topLeft, horizonY,
       topRight, horizonY,
       bottomRight, height,
       bottomLeft, height);
  // Draw the white road edges.
  fill(255);

  quad(topLeft, horizonY,
       topLeft + 2, horizonY,
       bottomLeft + 6, height,
       bottomLeft, height);

  quad(topRight - 2, horizonY,
       topRight, horizonY,
       bottomRight, height,
       bottomRight - 6, height);
}
