//  Programming 1: Object Oriented Game
//  Noah Quintos - 2026

// CONTROLS

//  Click and drag the point to the designated point while staying inside the shown boundaries in order to complete the fold.

//  REFERENCES

//  Finding a point's distance from a line for Fold Simulation
//  https://en.wikipedia.org/wiki/Distance_from_a_point_to_a_line

//  Vector projection for Fold Simulation
//  https://www.khanacademy.org/math/linear-algebra/matrix-transformations/lin-trans-examples/v/introduction-to-projections

int lives;
int currentStep;

ArrayList<Step> steps; // ArrayList of the current and future steps

Paper paper = new Paper();

void setup() {
  
  size(800, 800);
  
  strokeWeight(5);

  steps = new ArrayList<Step>();
  
  // precreases
  steps.add(new Step(new PVector(400, 100), new PVector(400, 700), new PVector(100, 400), new PVector(700, 400), false));
  steps.add(new Step(new PVector(400, 700), new PVector(400, 100), new PVector(100, 400), new PVector(700, 400), false));
  
  steps.add(new Step(new PVector(100, 400), new PVector(700, 400), new PVector(400, 100), new PVector(400, 700), false));
  steps.add(new Step(new PVector(700, 400), new PVector(100, 400), new PVector(400, 100), new PVector(400, 700), false));
  
  steps.add(new Step(new PVector(250, 250), new PVector(550, 550), new PVector(550, 250), new PVector(250, 550), false));
  steps.add(new Step(new PVector(550, 550), new PVector(250, 250), new PVector(550, 250), new PVector(250, 550), false));
  
  steps.add(new Step(new PVector(550, 250), new PVector(250, 550), new PVector(250, 250), new PVector(550, 550), false));
  steps.add(new Step(new PVector(250, 550), new PVector(550, 250), new PVector(250, 250), new PVector(550, 550), false));
  
  // collapse
  steps.add(new Step(new PVector(400, 100), new PVector(400, 700), new PVector(100, 400), new PVector(700, 400), false));
  
  // open & squash
  steps.add(new Step(new PVector(400, 700), new PVector(400, 100), new PVector(100, 400), new PVector(700, 400), false));
  
  // sides
  steps.add(new Step(new PVector(700, 400), new PVector(400, 350), new PVector(400, 700), new PVector(600, 300), false));
  
  lives = 99;
  currentStep = 0;
}

void draw() {
  
  background(120, 125, 150);
  
  fill(0);
  textSize(30);
  text("lives: " + lives, 680, 50);
  text("step: " + currentStep, 680, 80);

  noStroke();
  
  // paper
  //fill(220);
  //stroke(0);
  
  //beginShape();
  
  //vertex(400, 100);
  //vertex(700, 400);
  //vertex(400, 700);
  //vertex(100, 400);
  
  //vertex(400, 100);
  
  //endShape();
  
  
  paper.display(currentStep, steps.get(currentStep).progressPercentage);
  
  
  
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
  
}

void keyPressed() {
  println(steps.size()); 
}
