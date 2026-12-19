class Segment {
 
  Vertex p1;
  Vertex p2;
  Vertex p3;
  Vertex p4;
  
  boolean isColour;
  boolean isQuad;
  
  float revealPercent;
  
  // triangle segment
  Segment(Vertex p1_, Vertex p2_, Vertex p3_, boolean isColour_, float t) {
    
    p1 = p1_;
    p2 = p2_;
    p3 = p3_;
    
    isColour = isColour_;
    
    isQuad = false;
    
    revealPercent = t;
    
  }
  
  // quad segment
  Segment(Vertex p1_, Vertex p2_, Vertex p3_, Vertex p4_, boolean isColour_, float t) {
    
    p1 = p1_;
    p2 = p2_;
    p3 = p3_;
    p4 = p4_;
    
    isColour = isColour_;
    
    isQuad = true;
    
    revealPercent = t;
    
  }
  
  void display(float t, color col) {
  
    // used for colour changing the paper partway throught the fold
    if (t >= revealPercent) {
      stroke(0);
      strokeWeight(5);
      
      if (isColour) {
        fill(col);
      } else {
        fill(255); 
      }
      
      if (isQuad) {
        // draws quad segment
        
        beginShape();
        
        vertex(p1.position(t).x, p1.position(t).y);
        vertex(p2.position(t).x, p2.position(t).y);
        vertex(p3.position(t).x, p3.position(t).y);
        vertex(p4.position(t).x, p4.position(t).y);
  
        endShape(CLOSE);
        
      } else {
        // draws triangle segment
        
        triangle(p1.position(t).x, p1.position(t).y, p2.position(t).x, p2.position(t).y, p3.position(t).x, p3.position(t).y);
       
      } 
    }
  }
}
