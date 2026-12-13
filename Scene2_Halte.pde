// =============================================
// DIALOG — Semua scene
// =============================================

// ── DIALOG SCENE 1 ────────────────────────────
void drawDialogue1() {
  int t = millis() - sceneTime;
  textFont(fontSansSerif);

  fill(255, 240); stroke(60); strokeWeight(2);
  rect(20, 560, 1240, 120, 15);

  fill(40, 100, 220); noStroke();
  rect(35, 530, 180, 30, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text("Dokter (Narator)", 125, 545);

  fill(0); textAlign(LEFT, TOP); textSize(18);
  if      (t < 6000)  text("Hai teman-teman! Kalian tahu gak sih kalo merokok itu berbahaya?", 40, 575);
  else if (t < 10500) text("Penasaran gak kenapa rokok itu bisa berbahaya buat tubuh kita?", 40, 575);
  else                text("Yuk, ikut aku pergi!", 40, 575);
}

// ── DIALOG SCENE 2 ────────────────────────────
void drawDialogueScene2() {
  int t = millis() - sceneTime;
  textFont(fontSansSerif);

  fill(255, 240); stroke(60); strokeWeight(2);
  rect(20, 360, 350, 100, 15);

  fill(40, 100, 220); noStroke();
  rect(35, 335, 100, 30, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text("Dokter", 85, 350);

  fill(0); textAlign(LEFT); textSize(20);
  if (t < 7000) {
    text("Coba kita lihat, nih. Di halte", 45, 395);
    text("ini ada seseorang yang lagi",    45, 420);
    text("santai sambil merokok.",         45, 445);
  } else if (t < 10500) {
    text("Kelihatannya biasa aja, kan?", 45, 400);
    text("Tapi tunggu dulu...",          45, 430);
  } else {
    text("Yuk kita intip lebih dekat apa sih",  45, 395);
    text("yang sebenarnya ada di dalam",         45, 420);
    text("rokok itu.",                           45, 445);
  }
}

// ── DIALOG SCENE 3 ────────────────────────────
void drawDialogue3() {
  int t = millis() - scene3StartTime;

  fill(255, 240); stroke(60); strokeWeight(2);
  rect(20, 560, 1240, 140, 15);

  fill(40, 100, 220); noStroke();
  rect(35, 530, 180, 30, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text("Dokter (Narator)", 125, 545);

  fill(0); textAlign(LEFT, TOP); textSize(16);

  if (t < 6400) {
    text("Nah, di dalam sebatang rokok ini ternyata ada lebih dari 4.000 zat kimia, lho!", 40, 572);

  } else if (t < 9400) {
    text("Beberapa yang paling berbahaya di antaranya:", 40, 572);

  } else if (t < 15500) {
    text("Pertama, ada nikotin — zat yang bikin perokok jadi ketagihan dan susah berhenti.", 40, 572);

  } else if (t < 23200) {
    text("Kedua, ada tar — cairan lengket berwarna hitam yang bisa menempel di paru-paru", 40, 572);
    text("dan jadi salah satu penyebab kanker.", 40, 596);

  } else if (t < 35000) {
    text("Ketiga, ada karbon monoksida — gas beracun yang sama seperti yang keluar dari knalpot.", 40, 572);
    text("Gas ini bisa menggantikan oksigen di dalam darah kita.", 40, 596);

  } else {
    text("Dan masih banyak lagi zat berbahaya lainnya, seperti arsenik, formaldehida,", 40, 572);
    text("sampai amonia yang biasa dipakai buat bahan pembersih.", 40, 596);
  }
}

// ── DIALOG SCENE 4 ────────────────────────────
void drawDialogueScene4() {
  int t = millis() - sceneTime;
  textFont(fontSansSerif);

  String speakerName = "";
  String line1 = "", line2 = "", line3 = "";
  float boxWidth = 830;

  if      (t >= 1000  && t < 4000)  { speakerName = "Kakek";   line1 = "*Uhuk! Uhuk!*"; line2 = "(Kakek batuk keras karena terpapar asap rokok)"; boxWidth = 450; }
  else if (t >= 4000  && t < 8500)  { speakerName = "Kakek";   line1 = "\"Aduhh... kebule marai sesek!\""; line2 = "Artinya: \"Aduh... asapnya bikin sesak napas!\""; boxWidth = 400; }
  else if (t >= 8500  && t < 15000) { speakerName = "Perokok"; line1 = "\"Oh, iya, Pak. Sepurane nggih...\""; line2 = "Artinya: \"Oh, iya, Pak. Mohon maaf ya...\""; boxWidth = 370; }
  else if (t >= 15000 && t < 23100) { speakerName = "Dokter";  line1 = "\"Ternyata bukan cuma perokoknya aja yang kena dampaknya. Orang di"; line2 = "sekitarnya yang menghirup asap rokok ini disebut\""; boxWidth = 610; }
  else if (t >= 23300)              { speakerName = "Dokter";  line1 = "\"perokok pasif. Dan risikonya bisa sama bahayanya, bahkan lebih berbahaya "; line2 = " untuk kelompok rentan seperti lansia yang daya tahan tubuhnya sudah menurun.\""; boxWidth = 820; }

  if (line1.equals("")) return;

  int boxY = 420, boxHeight = 125;
  fill(255, 245); stroke(40); strokeWeight(2.5);
  rect(40, boxY, boxWidth, boxHeight, 15);

  fill(40, 100, 220); noStroke();
  rect(60, boxY - 35, 120, 35, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text(speakerName, 120, boxY - 17);

  fill(0); textAlign(LEFT, TOP); textSize(18);
  if (!line1.equals("")) text(line1, 65, boxY + 20);
  if (!line2.equals("")) text(line2, 65, boxY + 40);
  if (!line3.equals("")) text(line3, 65, boxY + 60);
}


//---Dialouge 5 ----
void drawDialogue5() {
  int t = millis() - scene5StartTime;
  textFont(fontSansSerif);

  fill(255, 240); stroke(60); strokeWeight(2);
  rect(20, 560, 1240, 140, 15);

  fill(40, 100, 220); noStroke();
  rect(35, 530, 180, 30, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text("Dokter (Narator)", 125, 545);

  fill(0); textAlign(LEFT, TOP); textSize(16);

  if (t < 15200) {
    // 1.6s – 9.2s
    text("Paparan asap rokok, walau cuma jadi perokok pasif, bisa berdampak buruk banget", 40, 572);
    text("buat tubuh, apalagi buat lansia yang fungsi paru-parunya sudah menurun seiring usia.", 40, 596);

  } else if (t < 23400) {
    // 9.7s – 21.4s
    text("Dampaknya bisa berupa gangguan pernapasan yang lebih berat,", 40, 572);
    text("seperti sesak napas dan batuk berkepanjangan seperti yang tadi kita lihat.", 40, 596);

  } else if (t < 34600) {
    // 22.2s – 27.6s
    text("Memperparah penyakit yang sudah ada, misalnya PPOK, asma,", 40, 572);
    text("atau gangguan jantung yang umum diderita lansia.", 40, 596);

  } else if (t < 39600) {
    // 28.1s – 33.6s
    text("Dalam jangka panjang, bisa meningkatkan risiko stroke,", 40, 572);
    text("penyakit jantung, dan kanker paru-paru.", 40, 596);

  } else {
    // 33.9s – 48.7s
    text("Makanya, penting banget buat kita saling menjaga, terutama menjaga orang", 40, 572);
    text("yang kita sayangi — anak-anak dan lansia di sekitar kita dari paparan asap rokok.", 40, 596);
  }
}

//Dialouge 6
void drawDialogue6() {
  int t = millis() - scene6StartTime;
  textFont(fontSansSerif);

  fill(255, 240); stroke(60); strokeWeight(2);
  rect(20, 460, 850, 140, 15);

  fill(40, 100, 220); noStroke();
  rect(35, 430, 180, 30, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text("Dokter (Narator)", 125, 445);

  fill(0); textAlign(LEFT, TOP); textSize(16);

  if (t < 8000) {
    // 0.9s + 6s = 6.9s
    text("Dan coba lihat, deh. Setelah selesai, puntung rokoknya dibuang begitu saja ke bawah.", 40, 472);

  } else if (t < 16400) {
    // 6.5s + 6s = 12.5s
    text("Padahal ini juga jadi salah satu bentuk kurangnya etika dalam merokok,", 40, 472);
    text("karena bisa mencemari lingkungan sekitar.", 40, 496);
  }
}

// Dialouge 7
// ── DIALOG SCENE 7 ────────────────────────────
void drawDialogue7() {
  int t = millis() - scene7StartTime;
  textFont(fontSansSerif);

  fill(255, 240); stroke(60); strokeWeight(2);
  rect(20, 560, 1240, 140, 15);

  fill(40, 100, 220); noStroke();
  rect(35, 530, 180, 30, 8);
  fill(255); textAlign(CENTER, CENTER); textSize(16);
  text("Dokter (Narator)", 125, 545);

  fill(0); textAlign(LEFT, TOP); textSize(16);

  if (t < 12000) {
    // 0.9s – 10.0s
    text("Kenapa sih orang bisa sampai buang puntung rokok sembarangan gitu aja,", 40, 572);
    text("padahal tahu itu gak baik? Ini semua berkaitan dengan ketergantungan nikotin.", 40, 596);

  } else if (t < 20500) {
    // 10.6s – 18.5s
    text("Nikotin itu zat adiktif yang bekerja cepat mempengaruhi otak,", 40, 572);
    text("bikin perasaan menjadi tenang sesaat, tapi efeknya cepat hilang.", 40, 596);

  } else if (t < 24200) {
    // 19.0s – 23.2s
    text("Makanya perokok jadi pengen merokok lagi dan lagi.", 40, 572);

  } else {
    // 23.7s – 33.0s
    text("Lama-kelamaan, tubuh jadi terbiasa dan menuntut nikotin secara terus-menerus.", 40, 572);
    text("Inilah yang bikin banyak orang susah berhenti merokok, walaupun mereka tahu risikonya.", 40, 596);
  }
}
