// =============================================
// SCENE CREDIT — Rolling Credits
// =============================================

PFont fontJudul, fontBesar, fontBiasa;
SoundFile laguRokok;
boolean laguRokokPlayed      = false;
boolean batukCreditPlayed    = false;
boolean masRokokCreditPlayed = false;
float creditPosY  = 0;
float creditSpeed = 4;
int   creditStartTime;

void drawSceneCredit(float t) {
  int elapsed = millis() - creditStartTime;

  background(135, 206, 235);
  textAlign(CENTER, CENTER);

  // ── Audio ────────────────────────────────
  if (!laguRokokPlayed && laguRokok != null) {
    laguRokok.amp(0.05);
    laguRokok.play();
    laguRokokPlayed = true;
  }
  // frameCount 420 / 24fps ≈ 17.5 detik
  if (elapsed >= 17500 && !batukCreditPlayed && grandpaCoughSF != null) {
    grandpaCoughSF.amp(1.5);
    grandpaCoughSF.play();
    batukCreditPlayed = true;
  }
  // frameCount 1000 / 24fps ≈ 41.6 detik
  if (elapsed >= 41600 && !masRokokCreditPlayed && smokerExcuseSF != null) {
    smokerExcuseSF.amp(1.5);
    smokerExcuseSF.jump(2);
    masRokokCreditPlayed = true;
  }
  
  // ==========================================
  // 1. JUDUL UTAMA
  // ==========================================
  fill(0, 40);
  textFont(fontJudul);
  text("BAHAYA DAN ETIKA MEROKOK", width/2 + 5, creditPosY + height/2 + 5); // Bayangan
  fill(255, 92, 0);
  text("BAHAYA DAN ETIKA MEROKOK", width/2, creditPosY + height/2); // Teks asli

  // Untuk teks berikutnya, kita gunakan fontBesar (Kategori) dan fontBiasa (Isi)
  fill(255, 92, 0);
  textFont(fontBesar);
  
  // ==========================================
  // 2. PRESENTED BY
  // ==========================================
  text("PRESENTED BY", width/2, creditPosY + 600);
  fill(255); textFont(fontBiasa);
  text("Universitas Islam Indonesia", width/2, creditPosY + 660);
  text("Program Studi Informatika", width/2, creditPosY + 710);
  text("Mata Kuliah Grafika dan Multimedia", width/2, creditPosY + 760);

  // ==========================================
  // 3. TEAM
  // ==========================================
  fill(255, 92, 0); textFont(fontBesar);
  text("TEAM", width/2, creditPosY + 950);
  fill(255); textFont(fontBiasa);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 1010);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 1060);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 1110);
  text("Hafidz Ridho Fajriz Riyanto (24523008)", width/2, creditPosY + 1160);

  // ==========================================
  // 4. CAST
  // ==========================================
  fill(255, 92, 0); textFont(fontBesar);
  text("CAST", width/2, creditPosY + 1350);
  fill(255); textFont(fontBiasa);
  fill(0, 70); text("Dokter", width/2, creditPosY + 1410); fill(255); // Sub-kategori warna agak gelap
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 1460);
  fill(0, 70); text("Perokok", width/2, creditPosY + 1540); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 1590);
  fill(0, 70); text("Kakek", width/2, creditPosY + 1670); fill(255);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 1720);

  // ==========================================
  // 5. PRODUCTION TEAM (DIPISAH PER DIVISI)
  // ==========================================
  fill(255, 92, 0); textFont(fontBesar);
  text("PRODUCTION TEAM", width/2, creditPosY + 1950);
  
  fill(0, 70); textFont(fontBiasa); text("PROJECT LEADER", width/2, creditPosY + 2020); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 2070);
  
  fill(0, 70); textFont(fontBiasa); text("STORYBOARD & STORY WRITER", width/2, creditPosY + 2170); fill(255);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 2220);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 2270);
  
  fill(0, 70); textFont(fontBiasa); text("PROCESSING PROGRAMMER", width/2, creditPosY + 2370); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 2420);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 2470);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 2520);
  
  fill(0, 70); textFont(fontBiasa); text("CHARACTER DESIGNER", width/2, creditPosY + 2620); fill(255);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 2670);
  
  fill(0, 70); textFont(fontBiasa); text("BACKGROUND DESIGNER", width/2, creditPosY + 2770); fill(255);
  fill(0, 50); text("Ruang Dokter", width/2, creditPosY + 2820); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 2870);
  fill(0, 50); text("Halte", width/2, creditPosY + 2950); fill(255);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 3000);
  
  fill(0, 70); textFont(fontBiasa); text("ANIMATION DESIGNER", width/2, creditPosY + 3100); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 3150);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 3200);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 3250);
  
  fill(0, 70); textFont(fontBiasa); text("AUDIO EDITOR", width/2, creditPosY + 3350); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 3400);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 3450);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 3500);
  
  fill(0, 70); textFont(fontBiasa); text("DOCUMENTATION", width/2, creditPosY + 3600); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 3650);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 3700);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 3750);
  text("Hafidz Ridho Fajriz Riyanto (24523008)", width/2, creditPosY + 3800);
  
  fill(0, 70); textFont(fontBiasa); text("TESTING", width/2, creditPosY + 3900); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 3950);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 4000);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 4050);
  
  fill(0, 70); textFont(fontBiasa); text("VOICE TALENT", width/2, creditPosY + 4150); fill(255);
  text("Dianta Arya Zaki Hanif (24523159)", width/2, creditPosY + 4200);
  text("Eka Septy Pricilia (24523221)", width/2, creditPosY + 4250);
  text("Naufal Luthfi Maulana (24523119)", width/2, creditPosY + 4300);

  // ==========================================
  // 6. BACKGROUND MUSIC & SFX
  // ==========================================
  fill(255, 92, 0); textFont(fontBesar);
  text("BACKGROUND MUSIC", width/2, creditPosY + 4500);
  fill(255); textFont(fontBiasa);
  text("Rokok Itu Racun by Syaki & Kisya", width/2, creditPosY + 4560);
  text("Black Mamba by aespa", width/2, creditPosY + 4610);
  
  fill(255, 92, 0); textFont(fontBesar);
  text("SOUND EFFECT", width/2, creditPosY + 4750);
  fill(255); textFont(fontBiasa);
  text("ZONK LMAD Brady Era Version by Dylan Hanson", width/2, creditPosY + 4810);
  text("Jutsu Naruto Sound Effect by Mix Sound Effect", width/2, creditPosY + 4860);
  text("Poof Sound Effect Naruto by Titan", width/2, creditPosY + 4910);

  // ==========================================
  // 7. SOFTWARE USED
  // ==========================================
  fill(255, 92, 0); textFont(fontBesar);
  text("SOFTWARE USED", width/2, creditPosY + 5050);
  fill(255); textFont(fontBiasa);
  text("Processing IDE", width/2, creditPosY + 5110);
  text("Java", width/2, creditPosY + 5160);
  text("Processing Sound Library", width/2, creditPosY + 5210);
  text("Canva", width/2, creditPosY + 5260);
  text("Audacity", width/2, creditPosY + 5310);

  // ==========================================
  // 8. SPECIAL THANKS
  // ==========================================
  fill(255, 92, 0); textFont(fontBesar);
  text("SPECIAL THANKS", width/2, creditPosY + 5450);
  fill(255); textFont(fontBiasa);
  text("Allah SWT", width/2, creditPosY + 5510);
  text("Kedua Orang Tua & Keluarga", width/2, creditPosY + 5560);
  text("Ir. Izzati Muhimmah, S.T., M.Sc., Ph.D. (Dosen Pengampu)", width/2, creditPosY + 5610);
  text("Universitas Islam Indonesia", width/2, creditPosY + 5660);
  text("Program Studi Informatika", width/2, creditPosY + 5710);
  text("Teman-Teman Kelas B TA 2025/2026", width/2, creditPosY + 5760);
  text("Seluruh Anggota Kelompok", width/2, creditPosY + 5810);
  
  // Teks paragraf ucapan terima kasih dibuat membungkus (width - 200) agar tidak bablas keluar layar kiri-kanan
  text("Seluruh pihak yang tidak dapat kami sebutkan satu per satu, yang telah membantu baik secara langsung maupun tidak langsung dalam proses penyelesaian proyek ini.", 
       100, creditPosY + 5860, width - 200, 150);

  // ==========================================
  // 9. PESAN PENUTUP & THE END
  // ==========================================
  fill(255, 92, 0); textFont(fontBesar);
  text("PESAN PENUTUP", width/2, creditPosY + 6100);
  fill(255); textFont(fontBiasa);
  text("Merokok merugikan dirimu dan orang-orang di sekitarmu.", width/2, creditPosY + 6160); // Silakan ubah teks pesan penutup ini sesuai keinginan
  
  // Penutup Akhir menggunakan fontJudul
  fill(255, 92, 0); textFont(fontJudul);
  text("THE END", width/2, creditPosY + 6640);
  
  // Pergerakan naik
  creditPosY -= creditSpeed; 

  // LOGIKA KELUAR OTOMATIS: 
  // Jika koordinat teks "THE END" (creditPosY + 6400) sudah naik melewati batas atas layar (< -100), program auto-close
  if (creditPosY + 6640 < 360) { 
    laguRokok.stop();
    exit(); 
  }
}
