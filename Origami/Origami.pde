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

int currentScreen;
// 0 = start screen
// 1 = in game screen
// 2 = game over screen
// 3 = win screen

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
  currentScreen = 0;
  
}

void draw() {
  
  background(80, 80, 100);
  
  if (currentScreen == 0) {
    // start screen
   
    fill(255);
    ellipse(400, 400, 200, 200);
    
    fill(col);
    triangle(370, 350, 370, 450, 450, 400);
    
  } else if (currentScreen == 1) {
    // gameplay screen
  
    displayLives();
  
    noStroke();
    
    paper.display(currentStep, steps.get(currentStep).progressPercentage, col);
    
      // resets game if out of lives
      if (lives <= 0) {
      
      currentStep = 0;
      
      for(Step s : steps) {
        s.foldState = 0;
        s.inProgress = false;
        s.foldProgress = s.start.copy();
      }
      
      lives = 3;
      currentScreen = 2;
    }
    
    steps.get(currentStep).update();
    steps.get(currentStep).display();
    
    // checks the current fold state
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
      
      // test if steps has reached the end
      if (currentStep != steps.size() - 1) {
        currentStep++;
      } else {
        currentStep = 0;
      
        // reset game
        for(Step s : steps) {
          s.foldState = 0;
          s.inProgress = false;
          s.foldProgress = s.start.copy();
        }
        
        // clears confetti Arraylist
        for(int i = confetti.size() - 1; i >= 0; i--) {
          confetti.remove(i);
        }
        
        lives = 3;
        currentScreen = 3;
      }
      
    }
    
    updateConfetti();
    
  } else if (currentScreen == 2) {
    // game over screen
    
    fill(0);
    textSize(50);
    
    text("Game Over!", 285, 300);
    
    fill(255);
    rect(400, 450, 200, 100);
    
    // draws a back arrow
    fill(col);
    stroke(0);
    beginShape();
    
    vertex(320, 450);
    vertex(360, 425);
    vertex(360, 440);
    vertex(480, 440);
    vertex(480, 460);
    vertex(360, 460);
    vertex(360, 475);
    
    endShape(CLOSE);
    
  } else if (currentScreen == 3) {
    // Win screen
    
    fill(0);
    textSize(50);
    
    text("You Win!", 310, 100);
    
    fill(col);
    
    // draws the final crane
    triangle(335, 325, 443, 279, 430, 331);
    triangle(435, 226, 467, 259, 434, 248);
    triangle(328, 329, 428, 334, 315, 424);
    triangle(329, 329, 377, 281, 427, 330);
    triangle(332, 327, 307, 209, 358, 300);
    triangle(401, 305, 432, 231, 431, 333);
    
    fill(255);
    rect(400, 550, 200, 100);
    
    // draws a back arrow
    fill(col);
    stroke(0);
    beginShape();
    
    vertex(320, 550);
    vertex(360, 525);
    vertex(360, 540);
    vertex(480, 540);
    vertex(480, 560);
    vertex(360, 560);
    vertex(360, 575);
    
    endShape(CLOSE);
    
  }
}

void displayLives() {
  
  // empty hearts
  for (int i = 0; i < 3; i ++) {
    
    fill(0);
    stroke(0);
    
    //draws an empty heart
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
    
    // draws a heart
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

// check UI button presses
void mousePressed() {
  
  if (currentScreen == 0 && dist(mouseX, mouseY, 400, 400) <= 100) {
    currentScreen = 1;
  } else if (currentScreen == 2 && mouseX > 300 && mouseX < 500 && mouseY > 400 && mouseY < 500) {
    col = color(random(100, 255), random(100, 255), random(100, 255));
    currentScreen = 0;
  } else if (currentScreen == 3 && mouseX > 300 && mouseX < 500 && mouseY > 500 && mouseY < 600) {
    col = color(random(100, 255), random(100, 255), random(100, 255));
    currentScreen = 0;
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
