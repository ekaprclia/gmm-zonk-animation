// =============================================
// KARAKTER — Scene 8 Final (Dokter Penutup)
// =============================================

void drawDoctorFinal(float x, float y, int timeElapsed) {
  if (doctorIdleImg == null && doctorWaveImg == null) return;
  imageMode(CENTER);
  float docWidth  = 78;
  float docHeight = 170;
  // Lambaikan tangan mulai detik ke-35
  if (timeElapsed >= 35000) {
    if (doctorWaveImg != null) image(doctorWaveImg, x, y, docWidth, docHeight);
  } else {
    if (doctorIdleImg != null) image(doctorIdleImg, x, y, docWidth, docHeight);
  }
}
