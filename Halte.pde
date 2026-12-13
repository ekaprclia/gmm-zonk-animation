// =============================================
// HALTE — Shared assets, variabel, dan
//         fungsi background Scene 2, 4, 6
// =============================================
PFont fontSansSerif;
SoundFile bgScene2;
SoundFile bsScene1;
boolean bsScene1Played = false;
boolean bgScene2Played = false;
// ── Aset gambar ───────────────────────────────
PImage doctorImg;
PImage smokerImg;

// ── Audio ─────────────────────────────────────
SoundFile doctorVoice;      // scene 2
SoundFile doctorVoice4;     // scene 4
SoundFile grandpaCoughSF;
SoundFile grandpaComplainSF;
SoundFile smokerExcuseSF;
SoundFile scene6Voice;

// ── Flag audio ────────────────────────────────
boolean doctorPlayed          = false;
boolean grandpaCoughPlayed    = false;
boolean grandpaComplainPlayed = false;
boolean smokerExcusePlayed    = false;
boolean scene6VoicePlayed     = false;

// ── Timer scene ───────────────────────────────
int sceneTime;
int scene5StartTime;
int scene6StartTime;
int lastSecond = -1;

// ── Awan ──────────────────────────────────────
float cloud1X = 120;
float cloud2X = 430;
float cloud3X = 760;

// ── Matahari ──────────────────────────────────
float sunRotation = 0;

// ── Taxi ──────────────────────────────────────
float taxiX     = 1430;
float taxiSpeed = 3;

// ── Kamera / zoom ─────────────────────────────
float zoom       = 1.0;
float targetZoom = 1.0;
float zoomX      = 500;
float zoomY      = 265;

// ── Asap rokok ────────────────────────────────
float smokeTime = 0;

// =============================================
// HELPER — update animasi latar (awan, taxi)
// =============================================
void updateHalteAnim() {
  smokeTime += 0.02;
  if (smokeTime > 100) smokeTime = 0;

  cloud1X += 0.3; if (cloud1X > width + 60) cloud1X = -80;
  cloud2X += 0.2; if (cloud2X > width + 60) cloud2X = -80;
  cloud3X += 0.4; if (cloud3X > width + 60) cloud3X = -80;

  sunRotation += 0.2;

  taxiX -= taxiSpeed;
  if (taxiX < -180) taxiX = width + 150;
}

// =============================================
// SCENE 2 — Halte, Perokok + Dokter
// =============================================
void drawScene2(float localTime) {
  int t = millis() - sceneTime;
  
    if (t < 500 && !bgScene2Played && bgScene2 != null) {
    bgScene2.play();
     bgScene2.amp(0.1);
    bgScene2Played = true;
  }

  int second = t / 1000;
  if (second != lastSecond) { println("Scene2 detik: " + second); lastSecond = second; }

  targetZoom = (t > 15000 && t < 25000) ? 7.0 : 1.0;
  zoom = lerp(zoom, targetZoom, 0.07);

  background(125, 215, 255);
  pushMatrix();
  translate(width/2, height/2);
  scale(zoom);
  translate(-zoomX, -zoomY);

  drawSun();
  drawCloud(cloud1X, 90);
  drawCloud(cloud2X, 70);
  drawCloud(cloud3X, 100);
  drawBuildings();
  drawTree(70, 350);
  drawTree(890, 350);
  drawRoad();
  drawTaxi();
  drawHalte();
  drawSmoker2(450, 290, smokeTime);
  drawDoctor2(160, 345);

  updateHalteAnim();
  popMatrix();

  if (t > 500 && !doctorPlayed) { doctorVoice.play(); doctorPlayed = true; }
  drawDialogueScene2();
}

// =============================================
// SCENE 4 — Halte, Kakek + Perokok Pasif
// =============================================
void drawScene4Halte(float localTime) {
  int t = millis() - sceneTime;

  int second = t / 1000;
  if (second != lastSecond) { println("Scene4 detik: " + second); lastSecond = second; }

  zoom = 1.0; targetZoom = 1.0;

  background(125, 215, 255);
  pushMatrix();
  translate(width/2, height/2);
  scale(zoom);
  translate(-zoomX, -zoomY);

  drawSun();
  drawCloud(cloud1X, 90);
  drawCloud(cloud2X, 70);
  drawCloud(cloud3X, 100);
  drawBuildings();
  drawTree(70, 350);
  drawTree(890, 350);
  drawRoad();
  drawTaxi();
  drawHalte();
  drawDoctor4(160, 345);
  drawSmoker4(430, 300, smokeTime);
  drawGrandpa4(570, 300);

  updateHalteAnim();
  popMatrix();

  if (t >= 1000  && !grandpaCoughPlayed)    { grandpaCoughSF.play();    grandpaCoughPlayed    = true; }
  if (t >= 4000  && !grandpaComplainPlayed) { grandpaComplainSF.play(); grandpaComplainPlayed = true; }
  if (t >= 8500  && !smokerExcusePlayed)    { smokerExcuseSF.play();    smokerExcusePlayed    = true; }
  if (t >= 15000 && !doctorPlayed)          { doctorVoice4.play();      doctorPlayed          = true; }

  drawDialogueScene4();
}

// =============================================
// SCENE 6 — Halte, Buang Rokok
// =============================================
void drawScene6Halte(float localTime) {
  zoom = 1.0; targetZoom = 1.0;

  background(125, 215, 255);
  pushMatrix();
  translate(width/2, height/2);
  scale(zoom);
  translate(-zoomX, -zoomY);

  drawSun();
  drawCloud(cloud1X, 90);
  drawCloud(cloud2X, 70);
  drawCloud(cloud3X, 100);
  drawBuildings();
  drawTree(70, 350);
  drawTree(890, 350);
  drawRoad();
  drawTaxi();
  drawHalte();
  drawDoctor2(160, 345);
  drawbuang();

  updateHalteAnim();
  popMatrix();

  if (!scene6VoicePlayed && scene6Voice != null) { scene6Voice.play(); scene6VoicePlayed = true; }
  drawDialogue6();
}

// =============================================
// ELEMEN LATAR
// =============================================
void drawSky() { background(125, 215, 255); }

void drawSun() {
  pushMatrix();
  translate(950, 80);
  rotate(radians(sunRotation));
  stroke(255, 220, 0); strokeWeight(3);
  for (int i = 0; i < 12; i++) { line(45, 0, 65, 0); rotate(radians(30)); }
  popMatrix();
  noStroke(); fill(255, 220, 0);
  ellipse(950, 80, 70, 70);
}

void drawCloud(float x, float y) {
  noStroke(); fill(255);
  ellipse(x,      y,      45, 35);
  ellipse(x + 25, y - 10, 55, 45);
  ellipse(x + 55, y,      45, 35);
}

void drawBuildings() {
  building(40,  140, 230, color(170));
  building(210, 110, 300, color(185));
  building(350, 150, 250, color(165));
  building(540, 130, 320, color(175));
  building(710, 150, 260, color(190));
  building(900,  80, 220, color(170));
}

void building(float x, float w, float h, color c) {
  fill(c); noStroke(); rect(x, 360 - h, w, h);
  fill(240);
  for (float yy = 360 - h + 20; yy < 340; yy += 28)
    for (float xx = x + 15; xx < x + w - 15; xx += 22)
      rect(xx, yy, 10, 14);
}

void drawTree(float x, float y) {
  noStroke();
  fill(115, 70, 25); rect(x + 22, y - 90, 18, 90);
  fill(45, 170, 70);
  ellipse(x + 10, y - 80,  45, 45);
  ellipse(x + 35, y - 100, 55, 55);
  ellipse(x + 60, y - 80,  45, 45);
  ellipse(x + 35, y - 55,  60, 45);
}

void drawRoad() {
  noStroke();
  fill(100, 180, 80); rect(-140, 340, width + 280, 20);
  fill(200);          rect(-140, 360, width + 280, 100);
  fill(20);           rect(-140, 400, width + 280, 400);
  stroke(255); strokeWeight(4);
  for (int i = 10; i < width; i += 200) line(i, 500, i - 55, 500);
}

void drawHalte() {
  pushMatrix();
  translate(120, 0);
  noStroke();
  fill(75); rect(250, 145, 12, 215); rect(552, 145, 12, 215);
  fill(35, 125, 235); rect(220, 125, 370, 25, 8);
  fill(25, 105, 205); rect(220, 148, 370, 8);
  fill(165);          rect(245, 350, 330, 10);
  fill(230, 245, 255, 150); rect(262, 165, 288, 175);
  stroke(120); strokeWeight(3); noFill();
  rect(262, 165, 288, 175);
  line(406, 165, 406, 340);
  noStroke();
  fill(150, 90, 45); rect(320, 285, 170, 12); rect(320, 315, 170, 12);
  fill(90);          rect(340, 285, 8, 60);   rect(462, 285, 8, 60);
  fill(30, 105, 225); rect(305, 92, 200, 32, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(18);
  text("HALTE BUS", 405, 108);
  popMatrix();
}

void drawTaxi() {
  pushMatrix();
  translate(taxiX, 135);
  noStroke();
  fill(255, 210, 0);   rect(0, 380, 120, 35, 8);
  quad(25, 380, 50, 355, 85, 355, 105, 380);
  fill(180, 220, 255);
  quad(33, 378, 52, 360, 68, 360, 60, 378);
  quad(60, 378, 70, 360, 83, 360, 97, 378);
  fill(255, 0, 0);     rect(115, 392, 5, 8);
  fill(255, 255, 180); rect(0,   392, 5, 8);
  fill(40);
  ellipse(25, 418, 22, 22);
  ellipse(95, 418, 22, 22);
  fill(180);
  ellipse(25, 418, 10, 10);
  ellipse(95, 418, 10, 10);
  fill(0); rect(48, 347, 24, 8);
  fill(255); textSize(8); textAlign(CENTER, CENTER);
  text("TAXI", 60, 351);
  popMatrix();
}
