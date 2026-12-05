//  Programming 1: Object Oriented Game
//  Noah Quintos - 2026

DottedLine valley;
DottedLine mountain;

Step step;

void setup() {
  
  size(800, 800);
  
  strokeWeight(5);
  
  valley = new DottedLine(new PVector(400, 400), new PVector(600, 500), false);
  mountain = new DottedLine(new PVector(400, 500), new PVector(600, 600), true);
  
  step = new Step(new PVector(400, 200), new PVector(400, 600));
  
}

void draw() {
  
  background(120, 125, 150);
  
  fill(255);
  noStroke();
  triangle(400, 200, 200, 400, 600, 400);
  triangle(400, 600, 200, 400, 600, 400);
  
  //valley.display();
  //mountain.display();
  
  step.update();
  step.display();
}
