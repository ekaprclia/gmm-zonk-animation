// =============================================
// SCENE 7 — Puntung Rokok (Nikotin)
// =============================================

SoundFile scene7Voice;
boolean   scene7VoicePlayed = false;
int       scene7StartTime;

void drawScene7(float localTime) {
  background(250);

  if (!scene7VoicePlayed && scene7Voice != null) {
    scene7Voice.play();
    scene7VoicePlayed = true;
  }

  float pusatX = width / 2;
  float pusatY = height / 2;

  // ── 1. Abu rokok ──────────────────────────
  randomSeed(8888);
  noStroke();

  // Tumpukan abu utama
  for (int i = 0; i < 3000; i++) {
    float abuX = pusatX + randomGaussian() * 200;
    float abuY = pusatY + randomGaussian() * 150;
    float g    = random(30, 160);
    fill(g, g, g, random(140, 240));
    rect(abuX, abuY, random(1.5, 4.5), random(1.5, 4.5), 1);
  }

  // Bercak serpihan abu
  for (int j = 0; j < 10; j++) {
    float spotX = pusatX + random(-350, 350);
    float spotY = pusatY + random(-250, 250);
    for (int i = 0; i < 200; i++) {
      float abuX = spotX + randomGaussian() * 30;
      float abuY = spotY + randomGaussian() * 25;
      float g    = random(20, 140);
      fill(g, g, g, random(100, 220));
      rect(abuX, abuY, random(1.5, 4), random(1.5, 4), 1);
    }
  }

  // ── 2. Puntung rokok ──────────────────────
  randomSeed(54321);

  // Sebaran atas
  gambarPuntung(pusatX - 250, pusatY - 180, -45,  50, false);
  gambarPuntung(pusatX - 180, pusatY - 120,  60,  45, true);
  gambarPuntung(pusatX + 220, pusatY - 160,  15,  55, false);
  gambarPuntung(pusatX + 150, pusatY - 200, -75,  48, false);

  // Sebaran tengah
  gambarPuntung(pusatX - 100, pusatY -  30, 110,  52, false);
  gambarPuntung(pusatX -  40, pusatY -  50, -15,  60, false);
  gambarPuntung(pusatX +  50, pusatY -  20, 135,  50, false);
  gambarPuntung(pusatX + 180, pusatY +  10, -110, 45, true);

  // Sebaran bawah
  gambarPuntung(pusatX - 280, pusatY + 120,  35,  58, false);
  gambarPuntung(pusatX - 210, pusatY + 190, -20,  50, false);
  gambarPuntung(pusatX - 130, pusatY + 140, 125,  48, true);
  gambarPuntung(pusatX + 260, pusatY + 150, -40,  52, false);
  gambarPuntung(pusatX + 140, pusatY + 130,  85,  65, false);
  gambarPuntung(pusatX +  90, pusatY + 210, -10,  45, false);

  // Puntung terlempar jauh
  gambarPuntung(pusatX - 380, pusatY -  30, 160,  48, false);
  gambarPuntung(pusatX + 360, pusatY +  10,  -5,  50, false);

  // Dialog dipanggil sekali di sini, bukan di dalam gambarPuntung
  drawDialogue7();
}

void gambarPuntung(float x, float y, float r, float panjang, boolean penyet) {
  pushMatrix();
  translate(x, y);
  rotate(radians(r));

  float tebal         = penyet ? 26 : 22;
  float panjangFilter = panjang * 0.75;
  float panjangPutih  = panjang - panjangFilter;

  // Bayangan
  noStroke();
  fill(40, 40, 40, 30);
  rect(-4, 4, panjang + 8, tebal + 4, 6);

  stroke(130, 90, 60, 50);
  strokeWeight(1);

  // Batang putih
  fill(235);
  if (penyet) {
    beginShape();
    vertex(0, 2);
    vertex(panjangPutih, 0);
    vertex(panjangPutih, tebal);
    vertex(0, tebal - 2);
    vertex(-2, tebal / 2);
    endShape(CLOSE);
  } else {
    rect(0, 0, panjangPutih, tebal, 1);
  }

  // Filter kuning
  fill(205, 135, 75);
  rect(panjangPutih, 0, panjangFilter, tebal, 2);

  // Serat filter
  fill(140, 80, 30, 110);
  for (int i = 0; i < 12; i++) {
    rect(random(panjangPutih + 2, panjang - 2), random(2, tebal - 2), 1.5, 1.5);
  }

  // Ujung hangus
  fill(40, 35, 30);
  ellipse(0, tebal / 2, 5, tebal - 2);
  fill(20);
  for (int i = 0; i < 8; i++) {
    rect(random(-4, 2), random(2, tebal - 2), random(2, 4), random(2, 4));
  }

  popMatrix();
}
