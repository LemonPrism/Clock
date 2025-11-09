

boolean use24h = true;   
PFont font;



void setup() {
  size(600 , 300);  
  smooth(8);
 
  font = createFont("Menlo", 72, true);
  textFont(font);
  textAlign(CENTER, CENTER);
}

void draw() {
  background(18);

  int h = hour();
  int m = minute();
  int s = second();
  int yr = year();
  int mo = month();
  int dy = day();
  
  String ampm = "";
  int dHr = h;

  if (!use24h) {
    ampm = (h >= 12) ? " PM" : " AM";
    dHr = h % 12;
    if (dHr == 0) dHr = 12;
  }

  String hh = nf(dHr, 2);
  String mm = nf(m, 2);
  String ss = nf(s, 2);
  String timeStr = hh + ":" + mm + ":" + ss + (use24h ? "" : ampm);


  String dateStr = yr + "-" + nf(mo, 2) + "-" + nf(dy, 2);


  float cx = width * 0.5;
  float cy = height * 0.5;


  textSize(min(width, height) * 0.25);
  fill(0, 120);
  text(timeStr, cx + 3, cy + 3);
  fill(255);
  text(timeStr, cx, cy);

  textSize(min(width, height) * 0.08);
  fill(200);
  text(dateStr, cx, cy + (min(width, height) * 0.18));
}

void keyPressed() {
  if (key == 't' || key == 'T') {
    use24h = !use24h;
  }
}
