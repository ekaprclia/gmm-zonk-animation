// =============================================
// SCENE OPENING — Title Card + Kamera Pan
// =============================================

SoundFile soundZonk;
SoundFile soundBlackMamba;
boolean   mambaDiputar = false;

float camX, camY;
float camZoom    = 1.0;
int   stage      = 0;
int   timerStage = 0;
float zonkScale  = 0;

int            jumlahPuntung = 20;
PuntungOpening[] listPuntung = new PuntungOpening[20];

void initOpening() {
  soundZonk.play();
  soundZonk.amp(0.2);
  for (int i = 0; i < jumlahPuntung; i++) {
    listPuntung[i] = new PuntungOpening();
  }
  camZoom      = 2.8;
  camX         = width/2 - 380;
  camY         = height/2;
  stage        = 0;
  timerStage   = 0;
  zonkScale    = 0;
  mambaDiputar = false;
}

void drawSceneOpening(float localTime) {
  background(135, 206, 235);
  timerStage++;

  // ── 1. Puntung rokok berserakan di background ──
  for (int i = 0; i < jumlahPuntung; i++) {
    listPuntung[i].tampilkan();
  }

  // ── 2. Logika kamera stage by stage ───────────
  if (stage == 0) {
    camX = lerp(camX, width/2 - 380, 0.2);
    if (timerStage > 35) { stage = 1; timerStage = 0; }

  } else if (stage == 1) {
    camX = lerp(camX, width/2 - 160, 0.2);
    if (timerStage > 25) { stage = 2; timerStage = 0; }

  } else if (stage == 2) {
    camX = lerp(camX, width/2 + 40, 0.2);
    if (timerStage > 35) { stage = 3; timerStage = 0; }

  } else if (stage == 3) {
    camX = lerp(camX, width/2 + 320, 0.2);
    if (timerStage > 45) { stage = 4; timerStage = 0; }

  } else if (stage == 4) {
    camX    = lerp(camX,    width/2,  0.25);
    camY    = lerp(camY,    height/2, 0.25);
    camZoom = lerp(camZoom, 1.0,      0.25);
    if (timerStage > 20) { stage = 5; timerStage = 0; }

  } else if (stage == 5) {
    // Play Black Mamba sekali saja
    if (!mambaDiputar && soundBlackMamba != null) {
      soundBlackMamba.jump(103.7);
      soundBlackMamba.amp(0.5);
      mambaDiputar = true;
    }
    // Stop setelah 1 detik (24 fps × 1 dtk = 24 frame, pakai >= bukan == agar tidak miss)
    if (timerStage >= 25 && soundBlackMamba != null) {
      soundBlackMamba.stop();
      stage = 6;
    }
  }

  // ── 3. Aplikasikan matriks kamera ─────────────
  pushMatrix();
  translate(width/2, height/2);
  scale(camZoom);
  translate(-camX, -camY);

  textAlign(CENTER, CENTER);
  textFont(fontJudul);
  fill(0, 40);
  text("Bahaya dan Etika Merokok", width/2 + 5, height/2 + 5);
  fill(255, 92, 0);
  text("Bahaya dan Etika Merokok", width/2, height/2);
  popMatrix();

  // ── 4. Stiker ZONK ────────────────────────────
  if (stage == 5 || stage == 6) {
    pushMatrix();
    translate(width/2, height/2 - 150);
    rotate(radians(-12));
    scale(zonkScale);
    zonkScale = lerp(zonkScale, 1.0, 0.2);
    stroke(255); strokeWeight(8);
    fill(220, 20, 60);
    rect(-180, -60, 360, 110, 15);
    textAlign(CENTER, CENTER);
    fill(255); textSize(80);
    text("ZONK!", 0, -10);
    popMatrix();
  }
}

// =============================================
// CLASS PUNTUNG ROKOK
// =============================================
class PuntungOpening {
  float x, y, sudut, skala;

  PuntungOpening() {
    x = random(50, width - 50);
    y = random(50, height - 50);
    while (dist(x, y, width/2, height/2) < 200) {
      x = random(50, width - 50);
      y = random(50, height - 50);
    }
    sudut = random(0, 360);
    skala = random(0.7, 1.2);
  }

  void tampilkan() {
    pushMatrix();
    translate(x, y);
    rotate(radians(sudut));
    scale(skala);
    noStroke();
    fill(0, 30);        rect(-2, 2,  32, 10, 2);
    fill(212, 147, 88); rect(0,  0,  10,  8, 1);
    fill(245);          rect(10, 0,  18,  8, 1);
    fill(70);           rect(28, 1,   3,  6, 1);
    popMatrix();
  }
}
