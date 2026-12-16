//  Programming 1: Object Oriented Game
//  Noah Quintos - 2026

//  REFERENCES

//  Finding a point's distance from a line for Fold Simulation
//  https://en.wikipedia.org/wiki/Distance_from_a_point_to_a_line

//  Vector projection for Fold Simulation
//  https://www.khanacademy.org/math/linear-algebra/matrix-transformations/lin-trans-examples/v/introduction-to-projections

DottedLine valley;
DottedLine mountain;

int lives;
int currentStep;

ArrayList<Step> steps; // ArrayList of the current and future steps


void setup() {
  
  size(800, 800);
  
  strokeWeight(5);
  
  valley = new DottedLine(new PVector(100, 400), new PVector(700, 400), false);

  steps = new ArrayList<Step>();
  
  // precreases
  steps.add(new Step(new PVector(400, 100), new PVector(400, 700)));
  steps.add(new Step(new PVector(100, 400), new PVector(700, 400)));
  steps.add(new Step(new PVector(250, 250), new PVector(550, 550)));
  steps.add(new Step(new PVector(550, 250), new PVector(250, 550)));
  
  // collapse
  steps.add(new Step(new PVector(400, 100), new PVector(400, 700)));
  
  lives = 3;
  currentStep = 0;
}

void draw() {
  
  background(120, 125, 150);
  
  fill(0);
  textSize(30);
  text("lives: " + lives, 680, 50);
  text("step: " + currentStep, 680, 80);

  noStroke();
  
  fill(200);
  triangle(400, 100, 100, 400, 700, 400);
  fill(150);
  triangle(400, 700, 100, 400, 700, 400);
  
    if (lives <= 0) {
    
    println("reset");
    
    currentStep = 0;
    
    for(Step s : steps) {
      s.foldState = 0;
      s.inProgress = false;
      s.foldProgress = s.start.copy();
    }
    
    
    lives = 3;
  }
  
  valley.display();
  
  steps.get(currentStep).update();
  steps.get(currentStep).display();
  
  if (steps.get(currentStep).foldState == -1) {
    // fold failed
    steps.get(currentStep).foldState = 0;
    steps.get(currentStep).foldProgress = steps.get(currentStep).start;
    lives--;
    
  } else if (steps.get(currentStep).foldState == 1) {
    //fold successful
    steps.get(currentStep).foldState = 0;
    currentStep++;
  }
  
  if (steps.get(currentStep).checkDistanceFromCentre()) {
    fill(0, 255, 0);
  } else {
    fill(255, 0, 0);
  }
  
  ellipse(50,50,30,30);
  
}

void keyPressed() {
  println(steps.size()); 
}
