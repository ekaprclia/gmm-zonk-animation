// =============================================
// SCENE 8 — Penutup / Final
// =============================================

PImage doctorIdleImg;
PImage doctorWaveImg;
SoundFile finalDoctorVoice;
boolean finalDoctorPlayed = false;
int finalSceneTime;

float finalCloud1X = 270;
float finalCloud2X = 580;
float finalCloud3X = 910;
float finalSunRotation = 0;

int   fadeAlpha  = 0;
boolean isFadeOut = false;

void drawScene8Final(float localTime) {
  int t = millis() - finalSceneTime;

  // Langit
  background(125, 215, 255);

  // Matahari scene 8 (posisi berbeda dari halte lain)
  pushMatrix();
  translate(1100, 80);
  rotate(radians(finalSunRotation));
  stroke(255, 220, 0); strokeWeight(3);
  for (int i = 0; i < 12; i++) { line(45, 0, 65, 0); rotate(radians(30)); }
  popMatrix();
  noStroke(); fill(255, 220, 0);
  ellipse(1100, 80, 70, 70);

  // Lingkungan halte (offset turun 80px biar aspal menyempit)
  pushMatrix();
  translate(150, 80);
  drawCloud(finalCloud1X, 90);
  drawCloud(finalCloud2X, 70);
  drawCloud(finalCloud3X, 100);
  drawBuildings();
  drawHalte();
  popMatrix();

  // Jalanan (versi scene 8 — aspal lebih tipis)
  noStroke();
  fill(100, 180, 80); rect(-200, 420, width + 400, 20);
  fill(200);          rect(-200, 440, width + 400, 60);
  fill(20);           rect(-200, 500, width + 400, 220);
  stroke(255); strokeWeight(4);
  for (int i = -100; i < width + 200; i += 200) line(i, 590, i - 55, 590);

  // Dokter
  drawDoctorFinal(width / 2 - 200, 400, t);

  // Update animasi awan & matahari
  finalCloud1X += 0.3; if (finalCloud1X > width) finalCloud1X = -80;
  finalCloud2X += 0.2; if (finalCloud2X > width) finalCloud2X = -80;
  finalCloud3X += 0.4; if (finalCloud3X > width) finalCloud3X = -80;
  finalSunRotation += 0.2;

  // Play audio
  if (t > 200 && !finalDoctorPlayed && finalDoctorVoice != null) {
    finalDoctorVoice.play();
    finalDoctorPlayed = true;
  }

  // Trigger fade out di akhir
  if (t >= 38100) isFadeOut = true;

  // Dialog
  drawFinalDialogue();

  // Fade out overlay
  if (isFadeOut) {
    fadeAlpha = constrain(fadeAlpha + 5, 0, 255);
    noStroke(); fill(0, fadeAlpha);
    rect(0, 0, width, height);
  }
}
