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
ArrayList<Confetti> confetti;

color col; // paper colour

boolean inGame;

Paper paper = new Paper();

void setup() {
  
  size(800, 800);
  
  strokeWeight(5);
  
  rectMode(CENTER);
  ellipseMode(CENTER);

  steps = new ArrayList<Step>();
  confetti = new ArrayList<Confetti>();
  
  col = color(random(100, 255), random(100, 255), random(100, 255));
  
  // encodes the start and end points for each step with their fold lines
  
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
  steps.add(new Step(new PVector(400, 700), new PVector(400, 280), new PVector(310, 490), new PVector(490, 490), false));
  
  // sides
  steps.add(new Step(new PVector(400, 700), new PVector(400, 280), new PVector(310, 490), new PVector(490, 490), false));
  steps.add(new Step(new PVector(400, 700), new PVector(400, 280), new PVector(310, 490), new PVector(490, 490), false));
  
  lives = 3;
  currentStep = 0;
  
  inGame = false;
}

void draw() {
  
  background(80, 80, 100);
  
  if (inGame) {
  
    displayLives();
  
    noStroke();
    
    paper.display(currentStep, steps.get(currentStep).progressPercentage, col);
    
    
    
      if (lives <= 0) {
      
      //println("reset");
      
      currentStep = 0;
      
      for(Step s : steps) {
        s.foldState = 0;
        s.inProgress = false;
        s.foldProgress = s.start.copy();
      }
      
      lives = 3;
      inGame = false;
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
      
      for (int i = 0;  i < 50; i++) {
        confetti.add(new Confetti(steps.get(currentStep).end)); 
      }
      
      
      steps.get(currentStep).foldState = 0;
      currentStep++;
    }
    
    updateConfetti();
    
  } else {
   
    fill(255);
    ellipse(400, 400, 200, 200);
    
    fill(col);
    triangle(370, 350, 370, 450, 450, 400);
    
  }
  
}

void displayLives() {
  
  // empty hearts
  for (int i = 0; i < 3; i ++) {
    
    fill(0);
    stroke(0);
    
    beginShape();
    
    vertex(40 + (i * 100), 60);
    vertex(60 + (i * 100), 40);
    vertex(80 + (i * 100), 60);
    vertex(100 + (i * 100), 40);
    vertex(120 + (i * 100), 60);
    vertex(80 + (i * 100), 100);
    
    endShape(CLOSE);
  }
  
  // full hearts
  for (int i = 0; i < lives; i ++) {
    
    fill(255, 80, 80);
    stroke(0);
    
    beginShape();
    
    vertex(40 + (i * 100), 60);
    vertex(60 + (i * 100), 40);
    vertex(80 + (i * 100), 60);
    vertex(100 + (i * 100), 40);
    vertex(120 + (i * 100), 60);
    vertex(80 + (i * 100), 100);
    
    endShape(CLOSE);
  }
}

void mousePressed() {
  
  if (!inGame && dist(mouseX, mouseY, 400, 400) <= 100) {
      //println("start");
      inGame = true;
    }
    
}

void updateConfetti() {
  
  for(int i = confetti.size() - 1; i >= 0; i--) {
    confetti.get(i).update();
    confetti.get(i).display();
    
    if (confetti.get(i).lifespan >= confetti.get(i).maxLifespan) {
      confetti.remove(i); 
    }
  }
  
}
