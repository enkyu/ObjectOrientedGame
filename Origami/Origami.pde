//  Programming 1: Object Oriented Game
//  Noah Quintos - 2026

//  REFERENCES

//  Finding a point's distance from a line for Fold Simulation
//  https://en.wikipedia.org/wiki/Distance_from_a_point_to_a_line

//  Vector projection for Fold Simulation
//  https://www.khanacademy.org/math/linear-algebra/matrix-transformations/lin-trans-examples/v/introduction-to-projections

DottedLine valley;
DottedLine mountain;

Step step;

void setup() {
  
  size(800, 800);
  
  strokeWeight(5);
  
  valley = new DottedLine(new PVector(200, 400), new PVector(600, 400), false);
  mountain = new DottedLine(new PVector(200, 400), new PVector(600, 400), true);
  
  //step = new Step(new PVector(400, 200), new PVector(400, 600));
  step = new Step(new PVector(200, 200), new PVector(600, 600));
  
}

void draw() {
  
  background(120, 125, 150);
  
  fill(255);
  noStroke();
  fill(200);
  triangle(400, 200, 200, 400, 600, 400);
  fill(150);
  triangle(400, 600, 200, 400, 600, 400);
  
  valley.display();
  //mountain.display();
  
  step.update();
  step.display();
  
  if (step.checkDistanceFromCentre()) {
    fill(0, 255, 0);
  } else {
    fill(255, 0, 0);
  }
  
  ellipse(50,50,30,30);
}
