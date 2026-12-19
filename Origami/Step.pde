class Step {
  
  PVector start;
  PVector end;
  
  PVector foldProgress;
  
  float progressPercentage = 0;
  
  boolean inProgress = false;
  
  int foldState = 0;
  // -1 = fold failed
  //  0 = fold in progress
  //  1 = fold complete
  
  float distanceThreshold = 25;
  
  ArrayList<DottedLine> foldLines = new ArrayList<DottedLine>();
  
  Step(PVector start_, PVector end_, PVector foldStart_, PVector foldEnd_, boolean isMountain_) {
    
    start = new PVector(start_.x, start_.y);
    end = new PVector(end_.x, end_.y);
    
    foldProgress = new PVector(start_.x, start_.y);
   
    foldLines.add(new DottedLine(foldStart_, foldEnd_, isMountain_));
  }
  
  void display() {
    
    for(DottedLine l : foldLines) {
      l.display();
    }
    
    
    // show fold information if inProgress = true
    if (inProgress) {
      
      // distanceThreshold guideline
      strokeWeight(distanceThreshold * 2);
      stroke(150, 100);
      line(start.x, start.y, end.x, end.y);
      
      //fold information
      stroke(0);
      strokeWeight(5);
      //fill(sin(frameCount / 20.0) * 150 + 200); 
      noFill();
      
      //ellipse(end.x, end.y, distanceThreshold * 2 * (sin(frameCount / 20.0)), distanceThreshold * 2 * (sin(frameCount / 20.0)));
      circle(end.x, end.y, distanceThreshold * 2 + (sin(frameCount / 30.0) + 0.5) * 25);
    }
    
    // curret progress information
    stroke(0);
    fill(255);
    ellipse(foldProgress.x, foldProgress.y, distanceThreshold * 2, distanceThreshold * 2);
        
  }
  
  void update() {
    
    // check for clicking on the foldProgress ellipse
     if (mousePressed && dist(foldProgress.x, foldProgress.y, mouseX, mouseY) < 30) {
       inProgress = true;
     }
     
     // pause folding when mouse is released
     if (!mousePressed) {
       inProgress = false;
     }
     
     // check if mouse is too far from the line during folding
    if (inProgress && !checkDistanceFromCentre()) {
      inProgress = false;
      //background(255, 0, 0);
      //println("Fold Failed");
      foldState = -1;
    }
    
    // check if the fold has been completed successfully
    if (dist(foldProgress.x, foldProgress.y, end.x, end.y) < 10) {
      //println("Fold Complete");
      foldState = 1;
    }
     
     // updates the foldProgress dot
     if (inProgress) {
       
       // Projects a point from the mouse onto the vector between the start and end using the dot product
       PVector dir = end.copy().sub(start);
       PVector mouse = new PVector(mouseX, mouseY).sub(start);
       float dot = mouse.dot(dir) / dir.dot(dir);
       
       // constrains foldProgress to between the start and end points
       if (dist(mouseX, mouseY, start.x, start.y) + dist(mouseX, mouseY, end.x, end.y) < dist(start.x, start.y, end.x, end.y) * 1.01){
         foldProgress = start.copy().add(dir.copy().mult(dot)); 
       } 
     }
     
     // calculates the t value used for interpolation of drawing the paper
     progressPercentage = ((foldProgress.x - start.x) * (end.x - start.x) + (foldProgress.y - start.y) * (end.y - start.y)) / ((end.x - start.x) * (end.x - start.x) + (end.y - start.y) * (end.y - start.y));
      
     fill(0);
     //text(progressPercentage, 50, 50);
  }
  
  // detects if the mouse's distance from the guide is past the distance threshold using a formula that calculates the perpendicular distance from the start and end points
  boolean checkDistanceFromCentre() {
    return (abs((end.y - start.y) * mouseX - (end.x - start.x) * mouseY + end.x * start.y - end.y * start.x) / sqrt( (end.y - start.y) * (end.y - start.y) + (end.x - start.x) * (end.x - start.x)) < distanceThreshold);
  }

}
