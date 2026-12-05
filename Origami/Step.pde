class Step {
  
  PVector start;
  PVector end;
  
  PVector foldProgress;
  
  float distanceThreshold = 25;
  
  Step(PVector start_, PVector end_) {
    
    start = new PVector(start_.x, start_.y);
    end = new PVector(end_.x, end_.y);
    
    foldProgress = new PVector(start_.x, start_.y);
  }
  
  void display() {
    
    strokeWeight(80);
    stroke(200, 100);
    
    line(start.x, start.y, end.x, end.y);
    
    stroke(0);
    strokeWeight(5);
    
    
    fill(255, 0, 0);
    ellipse(start.x, start.y, 50, 50);
    
    fill(0, 255, 0);
    ellipse(end.x, end.y, 50, 50);
    
    fill(0, 0, 255);
    ellipse(foldProgress.x, foldProgress.y, 50, 50);
    
  }
  
  void update() {
     if (mousePressed && dist(foldProgress.x, foldProgress.y, mouseX, mouseY) < 30) {
       foldProgress.x = mouseX;
       foldProgress.y = mouseY;
     }
  }
  
}
