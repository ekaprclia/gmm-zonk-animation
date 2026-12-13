void drawFinalDialogue() {
  int t = millis() - finalSceneTime;

  String speakerName = "Dokter";
  String line1 = "";
  String line2 = "";
  String line3 = "";
  
  float boxWidth = 950; 

  // Bagian 1: Detik 0.2 - 14.5 
  if (t >= 200 && t < 14500) {
    line1 = "\"Jadi, dari perjalanan kita tadi, kita belajar kalau rokok itu mengandung";
    line2 = "banyak zat berbahaya, gak cuma merugikan diri sendiri, tetapi juga merugikan orang";
    line3 = "di sekitar kita, termasuk orang tua dan lansia yang lebih rentan...\"";
    boxWidth = 680; 
  }
  // Bagian 2: Detik 14.5 - 29.5
  else if (t >= 14500 && t < 29500) {
    line1 = "\"...Ditambah lagi, ketergantungan nikotin bikin kebiasaan ini susah dihentikan.";
    line2 = "Yuk, mulai sekarang kita lebih peduli sama kesehatan diri sendiri dan orang-orang disekitar kita.";
    line3 = "Kalau kalian atau orang terdekat kalian merokok, gak ada salahnya buat mulai mengurangi...\"";
    boxWidth = 760;
  }
  // Bagian 3: Detik 29.5 - 41.0
  else if (t >= 29500 && t < 38100) {
    line1 = "\"...atau bahkan berhenti demi hidup yang lebih sehat.";
    line2 = "Terima kasih sudah menonton, sampai jumpa teman-teman!\"";
    boxWidth = 510;
  }

  if (line1.equals("")) return;

  int boxY = 450; 
  int boxHeight = 125; 

  pushStyle(); 
  fill(255, 245); 
  stroke(40);
  strokeWeight(2.5);
  rect(40, boxY, boxWidth, boxHeight, 15);

  fill(40, 100, 220); 
  rect(60, boxY - 35, 120, 35, 8);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(16);
  text(speakerName, 120, boxY - 17);

  fill(0);
  textAlign(LEFT, TOP);
  textSize(16); 

  if (!line1.equals("")) text(line1, 65, boxY + 20);
  if (!line2.equals("")) text(line2, 65, boxY + 50);
  if (!line3.equals("")) text(line3, 65, boxY + 80);
  popStyle();
}
