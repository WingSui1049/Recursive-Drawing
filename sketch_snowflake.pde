int level = 5;

void setup() {
  size(800, 800);
  background(255);
  stroke(0);
  noFill();
  noLoop();
}

void draw() {
  float r = 500;
  float cx = width / 2;
  float cy = height / 2 + 150;

  PVector A = new PVector(cx - r/2, cy);
  PVector B = new PVector(cx + r/2, cy);
  PVector C = new PVector(cx, cy - r * sqrt(3)/2);

  koch(A, B, level);
  koch(B, C, level);
  koch(C, A, level);
}

void koch(PVector a, PVector b, int n) {
  if (n == 0) {
    line(a.x, a.y, b.x, b.y);
    return;
  }

  PVector v = PVector.sub(b, a);
  v.div(3);

  PVector a1 = PVector.add(a, v);
  PVector b1 = PVector.sub(b, v);

  PVector peak = a1.copy();
  peak.add(rotate60(v));

  koch(a, a1, n - 1);
  koch(a1, peak, n - 1);
  koch(peak, b1, n - 1);
  koch(b1, b, n - 1);
}

PVector rotate60(PVector v) {
  float angle = PI / 3;
  float x = v.x * cos(angle) - v.y * sin(angle);
  float y = v.x * sin(angle) + v.y * cos(angle);
  return new PVector(x, y);
}
