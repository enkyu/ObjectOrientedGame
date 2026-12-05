class DottedLine {
 
  PVector start;
  PVector end;
  
  boolean isMountain;
  
  float segmentLength = 10;
  float gapLength = 3;
  
  float slope;
  
  
  // constructor
  DottedLine(PVector start_, PVector end_, boolean isMountain_) {
    
    // ensures the line still draws if the end is to the left of the start point
    if (start_.x < end_.x) {
      start = new PVector(start_.x, start_.y);
      end = new PVector(end_.x, end_.y);
    } else {
      start = new PVector(end_.x, end_.y);
      end = new PVector(start_.x, start_.y);
    }
    
    slope = (end.y - start.y) / (end.x - start.x); // calculates the slope between start and end points

    isMountain = isMountain_;
    
    // adjusts the segment spacing for mountain folds
    if (isMountain == true) {
      gapLength *= 1.5; 
    }
    
  }
  
  
  // draws the dotted line
  void display() {
    
    stroke(0);
    strokeWeight(5);
    fill(0);
    
    // temp variables used to track the position of the current line segment to draw
    float x = start.x;
    float y = start.y;
    
    //draws a dotted line from the start point until the end point using the Pythagorean theorem
    while (x < end.x - 1) {
     
      line(x, y, x +(segmentLength / sqrt(slope * slope + 1)), y + (segmentLength * slope / sqrt(slope * slope + 1)));
      
      // draws ellipses between line segments
      if (isMountain == true) {
        ellipse(x + (gapLength / 1.5) * (segmentLength / sqrt(slope * slope + 1)), y + (gapLength / 1.5) * (segmentLength * slope / sqrt(slope * slope + 1)), 2.5, 2.5);
      }
      
      x += gapLength * (segmentLength / sqrt(slope * slope + 1));
      y += gapLength * (segmentLength * slope / sqrt(slope * slope + 1));
      
    } 
  }
}
