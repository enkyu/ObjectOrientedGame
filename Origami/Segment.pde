class Segment {
 
  PVector p1;
  PVector p2;
  PVector p3;
  PVector p4;
  
  boolean isColour;
  boolean isQuad;
  
  // triangle segment
  Segment(PVector p1_, PVector p2_, PVector p3_, boolean isColour_) {
    
    p1 = new PVector(p1_.x, p1_.y);
    p2 = new PVector(p2_.x, p2_.y);
    p3 = new PVector(p3_.x, p3_.y);
    
    isColour = isColour_;
    
    isQuad = false;
    
  }
  
  // quad segment
  Segment(PVector p1_, PVector p2_, PVector p3_, PVector p4_, boolean isColour_) {
    
    p1 = new PVector(p1_.x, p1_.y);
    p2 = new PVector(p2_.x, p2_.y);
    p3 = new PVector(p3_.x, p3_.y);
    p4 = new PVector(p4_.x, p4_.y);
    
    isColour = isColour_;
    
    isQuad = true;
  }
  
  void display() {
  
    stroke(0);
    strokeWeight(5);
    
    if (isColour) {
      fill(255, 0, 0);
    } else {
      fill(255); 
    }
    
    if (isQuad) {
      
      beginShape();
      vertex(p1.x, p1.y);
      vertex(p2.x, p2.y);
      vertex(p3.x, p3.y);
      vertex(p4.x, p4.y);
      endShape(CLOSE);
      
    } else {
     
      triangle(p1.x, p1.y, p2.x, p2.y, p3.x, p3.y);
      
    }
    
  }
  
  
}
