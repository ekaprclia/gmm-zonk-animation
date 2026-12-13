// =============================================
// KARAKTER — Scene 2 (Dokter & Perokok)
// =============================================

void drawDoctor2(float x, float y) {
  if (doctorImg == null) return;
  imageMode(CENTER);
  image(doctorImg, x, y - 50, 90, 200);
}

void drawSmoker2(float x, float y, float t) {
  if (smokerImg == null) return;
  imageMode(CENTER);
  image(smokerImg, x + 10, y, 95, 135);

  // Asap mengepul ke atas
  noStroke();
  for (int i = 0; i < 4; i++) {
    float phase = t * 40 + i * 18;
    float sx    = x + 50 + sin(radians(phase * 3)) * 7;
    float sy    = y - 40 - (phase % 90);
    fill(210, 210, 210, 140 - i * 20);
    ellipse(sx, sy, 8 + i * 3, 8 + i * 3);
  }
}
