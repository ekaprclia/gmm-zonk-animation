// =============================================
// SCENE 3 — Rokok Close-Up
// =============================================

float    rokok_t          = 0;
int      currentTextIndex = -1;
int      lastSwitchTime   = 0;
int      displayDuration  = 2500;
String[] labels = { "Nikotin", "Tar", "Karbon Monoksida", "Arsenik & lainnya" };
int      scene3StartTime  = 0;
SoundFile scene3Voice;

void initScene3() {
  rokok_t          = 0;
  currentTextIndex = -1;
  lastSwitchTime   = millis();
}

void drawScene3(float localTime) {
  background(250, 250, 246);

  if (millis() - lastSwitchTime > displayDuration) {
    currentTextIndex++;
    if (currentTextIndex >= labels.length) currentTextIndex = -1;
    lastSwitchTime = millis();
  }

  pushMatrix();
    translate(width / 2, height / 2);
    rotate(radians(-30));
    drawCigarette();
    drawSmoke();
    drawLabels(currentTextIndex);
  popMatrix();

  rokok_t += 0.01;
  drawDialogue3();
}

void drawSmoke() {
  noFill();
  float n1 = map(noise(rokok_t),      0, 1, -40, 40);
  float n2 = map(noise(rokok_t + 10), 0, 1, -50, 50);
  float n3 = map(noise(rokok_t + 20), 0, 1, -60, 60);

  strokeWeight(18); stroke(230, 120);
  bezier(180, -10,  150+n1, -120,  60+n2, -140,  40+n2, -230);
  bezier( 40+n2, -230,  20+n2, -320, -60+n3, -300, -80+n3, -380);

  strokeWeight(10); stroke(250, 170);
  bezier(180, -10,  165+n1, -110,  90+n2, -130,  70+n2, -220);
  bezier( 70+n2, -220,  50+n2, -300, -10+n3, -290, -20+n3, -360);

  strokeWeight(2); stroke(120, 80);
  bezier( 40+n2, -230,  80+n3, -260, 100+n3, -320,  60+n3, -350);
  bezier(-20+n3, -330, -70+n3, -350, -90+n3, -410, -50+n3, -450);
}

void drawCigarette() {
  noStroke();
  fill(245); rect(-260, -18, 430, 36, 8);
  stroke(210);
  for (int i = -240; i < 150; i += 18) { line(i, -12, i+6, 12); }
  noStroke();
  fill(232, 167, 84); rect(-380, -18, 120, 36, 8);
  fill(245, 200, 120, 90);
  ellipse(-340, -5, 14, 10); ellipse(-310, 8, 12, 8); ellipse(-285, -8, 10, 7);
  fill(80);  rect(170, -18, 22, 36, 4);
  fill(220); ellipse(186, 0, 26, 34);
  fill(255); ellipse(188, 0, 18, 24);
  fill(90);
  for (int i = 0; i < 25; i++) { ellipse(178+random(-8,8), random(-10,10), 3, 3); }
  fill(255, 80, 0); ellipse(168, 0, 10, 10);
  noFill(); stroke(70, 50); strokeWeight(2);
  rect(-380, -18, 572, 36, 8);
}

void drawLabels(int index) {
  stroke(50, 150); strokeWeight(1.5);
  fill(50); textSize(22); textAlign(CENTER, CENTER);

  if (index >= 0) { line(-100, -18, -150, -120); text(labels[0], -150, -140); }
  if (index >= 1) { line(50, -18, 20, -100);     text(labels[1],   20, -120); }
  if (index >= 2) {
    line(150, -10, 270, -90);
    textAlign(LEFT, CENTER); text(labels[2], 280, -100); textAlign(CENTER, CENTER);
  }
  if (index >= 3) {
    line(165, 10, 240, 100);
    textAlign(LEFT, CENTER); text(labels[3], 250, 100);  textAlign(CENTER, CENTER);
  }
}
