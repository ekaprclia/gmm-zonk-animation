// =============================================
// SCENE 1 — Ruangan Dokter
// =============================================

PImage    dokter;
SoundFile doctor1;
boolean   doctor1Played = false;

void drawScene1(float localTime) {
  background(220);

  drawWall();
  drawFloor();
  drawLights();
  drawWindow();

  drawDesk();
  drawComputer();
  drawBooks();
  drawPhotoFrame();

  drawCabinet();
  drawDecoration();

  drawdokter();
  drawDialogue1();

  int elapsed = millis() - sceneTime;
  if (elapsed >= 13000 && !bsScene1Played && bsScene1 != null) {
    bsScene1.play();
    bsScene1.amp(0.1);
    bsScene1Played = true;
  }
}

// =============================================
// DINDING & LANTAI
// =============================================
void drawWall() {
  noStroke();

  // Dinding atas
  fill(134, 166, 189);
  rect(0, 0, width, 420);

  // Dinding bawah / alas
  fill(97, 113, 129);
  rect(0, 420, width, 120);

  // Lantai
  fill(155, 170, 186);
  rect(0, 540, width, 180);

  // Highlight dinding
  fill(255, 255, 255, 20);
  ellipse(width / 2, 170, 900, 320);
}

void drawFloor() {
  noStroke();

  fill(170, 182, 194);
  rect(0, 540, width, 180);

  // Bayangan tengah
  fill(0, 35);
  ellipse(width / 2, 610, 500, 70);
}

// =============================================
// LAMPU LANGIT-LANGIT
// =============================================
void drawLights() {
  stroke(90);
  strokeWeight(2);

  // Lampu kiri
  fill(90, 80, 90);
  rect(120, 25, 290, 12, 4);
  fill(245);
  rect(122, 37, 286, 10, 3);

  // Lampu kanan
  fill(90, 80, 90);
  rect(740, 25, 290, 12, 4);
  fill(245);
  rect(742, 37, 286, 10, 3);
}

// =============================================
// JENDELA
// =============================================
void drawWindow() {
  // Bingkai
  stroke(120, 80, 70);
  strokeWeight(6);
  fill(180, 225, 250);
  rect(0, 80, 250, 250);

  // Langit
  noStroke();
  fill(170, 220, 250);
  rect(8, 88, 234, 234);

  // Gedung-gedung luar
  fill(120, 150, 175);
  rect(40,  210, 50, 112);
  rect(80,  170, 70, 152);
  rect(155, 190, 35, 132);

  // Pantulan kaca
  stroke(255, 255, 255, 90);
  strokeWeight(5);
  line(20,  100, 180, 260);
  line(60,   90, 220, 250);
  line(20,  150, 120, 250);
}

// =============================================
// MEJA
// =============================================
void drawDesk() {
  noStroke();

  // Bayangan meja
  fill(0, 35);
  ellipse(650, 520, 420, 35);

  // Daun meja
  fill(168, 136, 122);
  rect(420, 380, 430, 18);
  fill(150, 120, 108);
  rect(420, 395, 430, 8);

  // Kaki kiri
  fill(168, 136, 122);
  rect(445, 398, 12, 150);
  rect(505, 398, 12, 150);

  // Kaki kanan
  rect(760, 398, 12, 150);
  rect(820, 398, 12, 150);

  // Penghubung bawah
  fill(145, 118, 105);
  rect(450, 520, 370, 6);
}

// =============================================
// KOMPUTER
// =============================================
void drawComputer() {
  noStroke();

  // Monitor (casing)
  fill(95, 105, 120);
  rect(520, 225, 170, 115, 18);

  // Layar monitor
  fill(205, 214, 224);
  rect(535, 240, 140, 90, 8);

  // Dudukan
  fill(175, 185, 195);
  rect(598, 330, 16, 42);
  rect(575, 370, 60, 10, 4);

  // Keyboard
  fill(240);
  rect(650, 388, 120, 12, 2);
}

// =============================================
// BUKU
// =============================================
void drawBooks() {
  noStroke();

  // Buku bawah
  fill(150, 40, 90);
  rect(450, 365, 70, 10, 3);
  fill(245);
  rect(450, 367, 60, 5);

  // Buku tengah
  fill(70, 70, 170);
  rect(450, 353, 70, 10, 3);
  fill(245);
  rect(450, 355, 60, 5);

  // Buku atas
  fill(210, 80, 120);
  rect(450, 341, 70, 10, 3);
  fill(245);
  rect(450, 343, 60, 5);
}

// =============================================
// BINGKAI FOTO
// =============================================
void drawPhotoFrame() {
  noStroke();

  // Bingkai
  fill(92, 68, 60);
  rect(735, 345, 42, 55);

  // Foto
  fill(50);
  rect(740, 350, 32, 40);

  // Kaki bingkai
  fill(92, 68, 60);
  triangle(748, 400, 758, 400, 753, 412);
}

// =============================================
// LEMARI
// =============================================
void drawCabinet() {
  // Body lemari
  stroke(180);
  strokeWeight(2);
  fill(238);
  rect(1025, 120, 180, 330);

  // Pintu kaca
  fill(220, 235, 245, 90);
  rect(1035, 130, 75, 310);
  rect(1120, 130, 75, 310);

  // Handle pintu
  stroke(120);
  line(1102, 270, 1102, 300);
  line(1128, 270, 1128, 300);

  // Rak-rak
  line(1035, 200, 1195, 200);
  line(1035, 270, 1195, 270);
  line(1035, 340, 1195, 340);

  noStroke();

  // Rak 1 — botol
  fill(220, 80, 80);   rect(1050, 165, 16, 30, 4); fill(255); rect(1053, 176, 10, 8);
  fill(90, 150, 255);  rect(1080, 160, 18, 35, 4); fill(255); rect(1083, 172, 12, 10);
  fill(80, 180, 120);  rect(1115, 168, 15, 27, 4); fill(255); rect(1118, 177, 9,  8);
  fill(240, 200, 70);  rect(1150, 165, 18, 30, 4); fill(255); rect(1153, 176, 12, 8);

  // Rak 2 — botol kecil
  fill(170, 90, 180);  rect(1055, 235, 18, 28, 4);
  fill(80, 180, 255);  rect(1090, 232, 16, 31, 4);
  fill(235);           rect(1135, 228, 25, 35, 4);

  // Rak 3 — kotak
  fill(90);  rect(1050, 360, 45, 45);
  fill(120); rect(1125, 360, 50, 50);
}

// =============================================
// DEKORASI RUANGAN
// =============================================
void drawDecoration() {
  // Sertifikat 1
  noStroke();
  fill(250); rect(360, 90, 70, 95, 5);
  fill(220); rect(368, 98, 54, 79);
  stroke(180);
  line(378, 118, 412, 118);
  line(378, 128, 412, 128);
  line(378, 138, 412, 138);
  noStroke();
  fill(80, 140, 255); ellipse(395, 160, 14, 14);

  // Sertifikat 2
  fill(250); rect(450, 90, 70, 95, 5);
  fill(220); rect(458, 98, 54, 79);
  stroke(180);
  line(468, 118, 502, 118);
  line(468, 128, 502, 128);
  line(468, 138, 502, 138);
  noStroke();
  fill(80, 140, 255); ellipse(485, 160, 14, 14);

  // Laci bawah meja
  fill(185, 155, 138); rect(720, 400, 95, 125);
  fill(170, 142, 126); rect(720, 400, 95, 8);
  stroke(180); line(720, 455, 815, 455);

  // Karpet
  noStroke();
  fill(185, 190, 198);
  ellipse(640, 610, 520, 110);

  // Overlay bayangan monitor
  fill(0, 18);
  rect(540, 245, 140, 90);

  // Overlay bayangan lemari
  fill(0, 20);
  rect(1025, 120, 180, 330);

  // Pantulan cahaya jendela
  stroke(255, 120);
  line(30,  110, 220, 300);
  line(60,   90, 240, 260);
  line(20,  170, 130, 300);
}

// =============================================
// KARAKTER DOKTER — Scene 1
// =============================================
void drawdokter() {
  image(dokter, 520, 210, 230, 370);

  // Play sekali saja menggunakan flag boolean
  if (!doctor1Played && doctor1 != null) {
    doctor1.amp(10);
    doctor1.play();
    doctor1Played = true;
  }
}
