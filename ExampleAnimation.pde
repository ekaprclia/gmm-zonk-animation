import processing.sound.*;

// =============================================
// KONFIGURASI UTAMA
// =============================================
final int FPS           = 24;
final int TOTAL_SECONDS = 350;
final int TOTAL_FRAMES  = FPS * TOTAL_SECONDS;

void setup() {
  size(1280, 720);
  frameRate(FPS);
  smooth(8);
  
  soundZonk = new SoundFile(this, "ZONK.mp3");
  soundBlackMamba = new SoundFile(this, "aespa - Black Mamba.mp3"); 
  fontJudul = createFont("Comicoon-Regular.ttf", 100, true);

  // --- Scene 1 ---
  dokter   = loadImage("data/dokter/dokterhi.png");
  doctor1  = new SoundFile(this, "data/VO/scene1.mp3");
  bsScene1 = new SoundFile(this, "data/SFX/BSScene1.mp3");

  // --- Scene 2 ---
  sceneTime   = millis();
  doctorVoice = new SoundFile(this, "data/VO/doctorscene2.mp3");
  bgScene2    = new SoundFile(this, "data/SFX/BGScene2.mp3");
  doctorImg   = loadImage("data/doctor_explain.png");
  smokerImg   = loadImage("data/perokok_angkatrokok.png");
  if (doctorImg == null) println("WARN: doctor_explain.png tidak ditemukan");
  if (smokerImg == null) println("WARN: perokok_angkatrokok.png tidak ditemukan");

  // --- Scene 3 ---
  scene3Voice = new SoundFile(this, "data/VO/scene3.mp3");

  // --- Scene 4 ---
  fontSansSerif = createFont("SansSerif", 18);
  smokerIdle        = loadImage("data/hisaprokok.png");
  smokerTurn        = loadImage("data/hembuskanrokok.png");
  grandpaIdle       = loadImage("data/kakekdudukidle.png");
  grandpaCough      = loadImage("data/kakek_batuk.png");
  grandpaChest      = loadImage("data/kakek_memegangdada.png");
  grandpaCoughSF    = new SoundFile(this, "data/VO/batuk_kakek.mp3");
  grandpaComplainSF = new SoundFile(this, "data/VO/kakek_mengeluh.mp3");
  smokerExcuseSF    = new SoundFile(this, "data/VO/masrokok.mp3");
  doctorVoice4      = new SoundFile(this, "data/VO/doctorscene4.mp3");
  if (smokerIdle   == null) println("WARN: hisaprokok.png tidak ditemukan");
  if (smokerTurn   == null) println("WARN: hembuskanrokok.png tidak ditemukan");
  if (grandpaIdle  == null) println("WARN: kakekdudukidle.png tidak ditemukan");
  if (grandpaCough == null) println("WARN: kakek_batuk.png tidak ditemukan");
  if (grandpaChest == null) println("WARN: kakek_memegangdada.png tidak ditemukan");

  // --- Scene 5 ---
  scene5Voice = new SoundFile(this, "data/VO/scene5.mp3");
  sehat       = createFont("Frankie Healthy.ttf", 18);

  // --- Scene 6 ---
  buang       = loadImage("data/buang.png");
  scene6Voice = new SoundFile(this, "data/VO/scene6.mp3");

  // --- Scene 7 ---
  scene7Voice = new SoundFile(this, "data/VO/scene7.mp3");

  // --- Scene 8 (Final) ---
  doctorIdleImg    = loadImage("data/doctor_idle.png");
  doctorWaveImg    = loadImage("data/doctor_wave.png");
  finalDoctorVoice = new SoundFile(this, "data/VO/scene8.mp3");
  if (doctorIdleImg == null) println("WARN: doctor_idle.png tidak ditemukan");
  if (doctorWaveImg == null) println("WARN: doctor_wave.png tidak ditemukan");

  // --- Scene Credit ---
  laguRokok  = new SoundFile(this, "data/SFX/LaguRokok.mp3");

  fontJudul  = createFont("Comicoon-Regular.ttf", 100, true);
  fontBesar  = createFont("Comic-Art.ttf", 60, true);
  fontBiasa  = createFont("Mr Sunshine 2.ttf", 50, true);
}

void draw() {
  background(10);
  runTimeline();

  if (frameCount % FPS == 0) {
    int s = frameCount / FPS;
    println("Progress: " + s + " / " + TOTAL_SECONDS + " detik");
  }

  if (frameCount >= TOTAL_FRAMES) {
    println("Animasi selesai!");
    exit();
  }
}
