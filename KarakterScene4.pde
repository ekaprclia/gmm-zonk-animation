// =============================================
// KARAKTER — Scene 4 (Dokter, Perokok, Kakek)
// =============================================

PImage smokerIdle;
PImage smokerTurn;
PImage grandpaIdle;
PImage grandpaCough;
PImage grandpaChest;

void drawDoctor4(float x, float y) {
  if (doctorImg == null) return;
  imageMode(CENTER);
  image(doctorImg, x, y - 50, 90, 200);
}

void drawSmoker4(float x, float y, float t) {
  if (smokerIdle == null || smokerTurn == null) return;
  imageMode(CENTER);

  int time = millis() - sceneTime;
  image((time < 12000) ? smokerIdle : smokerTurn, x, y, 95, 135);

  // Asap menuju kakek (horizontal)
  noStroke();
  for (int i = 0; i < 6; i++) {
    float phase = smokeTime * 40 + i * 22;
    float sx    = x + 35 + phase;
    float sy    = y - 35 + sin(radians(phase * 3)) * 4;
    fill(220, 220, 220, 120 - i * 15);
    ellipse(sx, sy, 10 + i * 2, 10 + i * 2);
  }
}

void drawGrandpa4(float x, float y) {
  if (grandpaIdle == null || grandpaCough == null || grandpaChest == null) return;
  imageMode(CENTER);

  int time = millis() - sceneTime;
  if      (time < 1000)  image(grandpaIdle,  x, y, 155, 130);
  else if (time < 3000)  image(grandpaCough, x, y, 155, 130);
  else                   image(grandpaChest, x, y, 155, 130);
}
