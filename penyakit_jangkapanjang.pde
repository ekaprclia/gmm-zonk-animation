// =============================================
// SCENE 5 — Penyakit Jangka Panjang
//           (Paru-paru, Jantung, Stroke)
// =============================================
SoundFile scene5Voice;

PFont sehat;
float t_anim  = 0;
float efekPasif = 0;

void drawScene5(float localTime) {
  background(240);


  // ── 1. PARU-PARU ──────────────────────────
  pushMatrix();
  translate(width/2 - 350, height/2 - 160);
  scale(0.7);

  float r = 241 - (efekPasif * 0.8);
  float g = 150 - (efekPasif * 1.8);
  float b = 145 - (efekPasif * 1.8);
  fill(r, g, b);
  stroke(180, 45, 45); strokeWeight(3);

  // Paru kiri
  beginShape();
  vertex(-38,-95); bezierVertex(-170,-120,-220,40,-185,170); bezierVertex(-165,245,-95,255,-40,175); bezierVertex(-10,120,-8,-10,-38,-95);
  endShape(CLOSE);
  // Paru kanan
  beginShape();
  vertex(38,-95); bezierVertex(170,-120,220,40,185,170); bezierVertex(165,245,95,255,40,175); bezierVertex(10,120,8,-10,38,-95);
  endShape(CLOSE);

  // Bronkus & Trakea
  stroke(245, 180, 180); strokeWeight(5);
  branch(-48,-80,-95,-35); branch(-95,-35,-135,-5); branch(-95,-35,-115,35);
  branch(-115,35,-145,85); branch(-70,5,-90,70);   branch(-70,5,-80,-50);
  branch(48,-80,95,-35);   branch(95,-35,135,-5);  branch(95,-35,115,35);
  branch(115,35,145,85);   branch(70,5,90,70);     branch(70,5,80,-50);
  strokeWeight(3);
  branch(-135,-5,-165,-25); branch(-135,-5,-170,20); branch(-145,85,-170,125);
  branch(-145,85,-150,160); branch(-90,70,-115,110); branch(-115,110,-125,150);
  branch(-85,55,-60,95);    branch(-60,95,-70,145);  branch(-70,-10,-40,20); branch(-40,20,-25,70);
  branch(135,-5,165,-25);   branch(135,-5,170,20);   branch(145,85,170,125);
  branch(145,85,150,160);   branch(90,70,115,110);   branch(115,110,125,150);
  branch(85,55,60,95);      branch(60,95,70,145);    branch(70,-10,40,20); branch(40,20,25,70);

  // Trakea
  stroke(180, 45, 45); strokeWeight(3); fill(241, 150, 145); rectMode(CENTER);
  rect(0,-180,36,150,10);
  pushMatrix(); translate(-22,-112); rotate(radians(-43)); rect(30,50,20,90,8); popMatrix();
  pushMatrix(); translate(22,-112);  rotate(radians(43));  rect(-30,50,20,90,8); popMatrix();

  // Bercak tumor
  if (efekPasif > 5) {
    float alpha = map(efekPasif, 5, 65, 0, 200);
    fill(245, 245, 245, alpha); stroke(200, 200, 200, alpha); strokeWeight(1);
    randomSeed(12345);
    for (int i = 0; i < 6; i++) { float mx = random(-140,-60); float my = random(-20,120); float uk = random(15,30)*(efekPasif/65.0); ellipse(mx,my,uk,uk+random(-5,5)); }
    for (int i = 0; i < 6; i++) { float mx = random(60,140);   float my = random(-20,120); float uk = random(15,30)*(efekPasif/65.0); ellipse(mx,my,uk,uk+random(-5,5)); }
  }

  fill(0); textAlign(CENTER); textFont(sehat);
  text("Kanker Paru-Paru", 0, 250);
  rectMode(CORNER);
  popMatrix();

  // ── 2. JANTUNG ────────────────────────────
  pushMatrix();
  translate(width/2 + 380, height/2 - 160);
  stroke(150, 30, 30); strokeWeight(4);
  fill(65, 105, 225);  rect(-35,-80,25,60,5); rect(-45,-80,30,20,5);
  fill(200, 40, 40);
  beginShape();
  vertex(-5,-60); bezierVertex(-10,-130,40,-130,35,-50); vertex(15,-50); bezierVertex(15,-100,-10,-100,-5,-60);
  endShape(CLOSE);
  rect(0,-115,8,20,2); rect(12,-118,8,20,2); rect(24,-113,8,20,2);
  fill(185, 45, 45);
  beginShape();
  vertex(-10,-60); bezierVertex(-90,-60,-95,40,-20,120); bezierVertex(20,150,75,70,65,-20); bezierVertex(60,-70,30,-70,-10,-60);
  endShape(CLOSE);
  beginShape();
  vertex(-10,-60); bezierVertex(-50,-60,-60,-20,-45,0); bezierVertex(-20,-10,-15,-30,-10,-60);
  endShape(CLOSE);
  strokeWeight(3);
  stroke(230, 60, 60);  line(-10,-10,-35,40); line(-35,40,-50,55); line(-35,40,-25,75);
  stroke(50, 120, 240); line(15,-20,-5,30);   line(-5,30,-15,85);  line(-5,30,15,60);
  fill(0); textAlign(CENTER); textFont(sehat);
  text("Penyakit Jantung", 0, 170);
  popMatrix();

  // ── 3. STROKE ─────────────────────────────
pushMatrix();
translate(width/2 + 30, height/2 - 120);

// Otak kiri
fill(244, 160, 160); stroke(192, 80, 77); strokeWeight(2.5);
ellipse(-55, 0, 230, 260);

// Otak kanan
ellipse(55, 0, 230, 260);

// Garis tengah
stroke(192, 80, 77); strokeWeight(2.5);
line(0, -125, 0, 125);

// Batang otak
fill(232, 128, 128);
rect(-18, 120, 36, 30, 8);

// Lipatan otak kiri
stroke(192, 80, 77); strokeWeight(1.5); noFill();
for (int i = 0; i < 5; i++) {
  float fy = -80 + i * 38;
  bezier(-130, fy, -118, fy-8, -108, fy-8, -98, fy);
}

// Lipatan otak kanan
for (int i = 0; i < 5; i++) {
  float fy = -80 + i * 38;
  bezier(130, fy, 118, fy-8, 108, fy-8, 98, fy);
}

// Pembuluh normal (kiri, hijau)
stroke(74, 158, 107); strokeWeight(3);
bezier(-55, -90, -65, -40, -60, 20, -70, 80);

// Pembuluh tersumbat (kanan, merah gelap)
stroke(139, 0, 0); strokeWeight(3.5);
bezier(55, -90, 65, -40, 60, 10, 65, 35);

// Sumbatan / clot
fill(139, 0, 0); stroke(90, 0, 0); strokeWeight(1.5);
ellipse(68, 45, 28, 20);
// Tanda X di sumbatan
stroke(255); strokeWeight(2);
line(60, 38, 76, 52);
line(76, 38, 60, 52);

// Lingkaran tanda bahaya (!)
fill(230, 57, 70); stroke(155, 28, 28); strokeWeight(1.5);
ellipse(100, 15, 32, 32);
fill(255); noStroke();
textAlign(CENTER, CENTER); textSize(22);
text("!", 100, 17); 

// Label normal (kiri)
fill(212, 237, 218); stroke(74, 158, 107); strokeWeight(1);
rect(-220, -15, 95, 26, 4);
fill(26, 92, 53); noStroke();
textAlign(CENTER, CENTER); textSize(12);  // ← hapus textStyle(NORMAL)
text("Aliran normal", -172, -2);
stroke(74, 158, 107); strokeWeight(1);
line(-125, -2, -90, -2);

// Label tersumbat (kanan)
fill(253, 232, 232); stroke(192, 80, 77); strokeWeight(1);
rect(115, 30, 130, 26, 4);
fill(155, 28, 28); noStroke();
textAlign(CENTER, CENTER); textSize(12);
text("Pembuluh tersumbat", 180, 43);
stroke(192, 80, 77); strokeWeight(1);
line(115, 43, 84, 43);

// Judul
fill(0); noStroke(); textFont(sehat);
textAlign(CENTER); textSize(16);
text("Risiko Stroke", 0, 175);

popMatrix();

  // ── 4. UPDATE ANIMASI ──────────────────────
  t_anim += 2;
  if (t_anim >= 300) efekPasif += 0.4;
  efekPasif = constrain(efekPasif, 0, 65);
  if (t_anim > 1000) { t_anim = 0; efekPasif = 0; }
  drawDialogue5();
}

void branch(float x1, float y1, float x2, float y2) { line(x1, y1, x2, y2); }
