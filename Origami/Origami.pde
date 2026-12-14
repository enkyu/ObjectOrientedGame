//  Programming 1: Object Oriented Game
//  Noah Quintos - 2026

//  REFERENCES

//  Finding a point's distance from a line for Fold Simulation
//  https://en.wikipedia.org/wiki/Distance_from_a_point_to_a_line

//  Vector projection for Fold Simulation
//  https://www.khanacademy.org/math/linear-algebra/matrix-transformations/lin-trans-examples/v/introduction-to-projections

DottedLine valley;
DottedLine mountain;

//Step step;

int lives;

ArrayList<Step> allSteps;  // ArrayList of all steps used to reference for resetting
ArrayList<Step> steps; // ArrayList of the current and future steps


void setup() {
  
  size(800, 800);
  
  strokeWeight(5);
  
  valley = new DottedLine(new PVector(100, 400), new PVector(700, 400), false);
  
  //step = new Step(new PVector(400, 200), new PVector(400, 600));
  //step = new Step(new PVector(400, 100), new PVector(400, 700));
  
  allSteps = new ArrayList<Step>();
  steps = new ArrayList<Step>();
  
  // precreases
  allSteps.add(new Step(new PVector(400, 100), new PVector(400, 700)));
  allSteps.add(new Step(new PVector(100, 400), new PVector(700, 400)));
  allSteps.add(new Step(new PVector(250, 250), new PVector(550, 550)));
  allSteps.add(new Step(new PVector(550, 250), new PVector(250, 550)));
  
  // collapes
  allSteps.add(new Step(new PVector(400, 100), new PVector(400, 700)));
  
  steps.addAll(allSteps);
  
  lives = 3;
}

void draw() {
  
  background(120, 125, 150);
  
  fill(0);
  textSize(30);
  text("lives: " + lives, 700, 50);
  
  fill(255);
  noStroke();
  fill(200);
  triangle(400, 100, 100, 400, 700, 400);
  fill(150);
  triangle(400, 700, 100, 400, 700, 400);
  
  valley.display();
  
  steps.get(0).update();
  steps.get(0).display();
  
  if (steps.get(0).foldState == -1) {
    background(255, 0, 0);
    lives--;
    steps.get(0).foldState = 0;
  } else if (steps.get(0).foldState == 1) {
    //background(0, 255, 0);
    //steps.get(0).foldState = 0;
    steps.remove(0);
  }
  
  if (steps.get(0).checkDistanceFromCentre()) {
    fill(0, 255, 0);
  } else {
    fill(255, 0, 0);
  }
  
  ellipse(50,50,30,30);
}

void keyPressed() {
  println(lives); 
}
