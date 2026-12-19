class Vertex {
  
  PVector start;
  PVector end;
  
  boolean isDynamic;
  
  // contructor for static vertices
  Vertex(PVector start_) {
   
  start = new PVector(start_.x, start_.y);
  
  isDynamic = false;
   
 }
 
 Vertex(PVector start_, PVector end_) {
   
   start = new PVector(start_.x, start_.y);
   end = new PVector(end_.x, end_.y);
   
   isDynamic = true;
 }
 
 PVector position(float t) {
   
   if (isDynamic) {
     // lerps position between start and end position based on fold progess
     return new PVector(lerp(start.x, end.x, t), lerp(start.y, end.y, t));
   } else {
     return start; 
   }
   
 }
  
}
