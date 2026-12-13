// =============================================
// TIMELINE MANAGER
//
//   0.0  –   7.0 → Opening (title card + kamera pan)
//   7.0  –  24.0 → Scene 1 (ruangan dokter)
//  24.0  –  34.0 → Scene 2 (halte, perokok + dokter)
//  34.0  –  81.0 → Scene 3 (close-up rokok)
//  81.0  – 114.0 → Scene 4 (halte, kakek)
// 114.0  – 167.0 → Scene 5 (penyakit jangka panjang)
// 167.0  – 184.0 → Scene 6 (buang rokok)
// 184.0  – 220.0 → Scene 7 (nikotin)
// 220.0  – 262.0 → Scene 8 (penutup/final)
// 262.0  →         Scene Credit (rolling credits)
// =============================================

final float S_OPENING_END  =  8.0;
final float S1_START       =  10.0;
final float S1_END         = 23.0;
final float S2_START       = 24.0;
final float S2_END         = 43.0;
final float S3_START       = 43.0;
final float S3_END         = 90.0;
final float S4_START       = 91.0;
final float S4_END         = 123.0;
final float S5_START       = 124.0;
final float S5_END         = 176.0;
final float S6_START       = 177.0;
final float S6_END         = 193.0;
final float S7_START       = 194.0;
final float S7_END         = 229.0;
final float S8_START       = 230.0;
final float S8_END         = 271.0;
final float S_CREDIT_START = 272.0;

boolean openingInitialized     = false;
boolean scene1Initialized      = false;
boolean scene2Initialized      = false;
boolean scene3Initialized      = false;
boolean scene4Initialized      = false;
boolean scene5Initialized      = false;
boolean scene6Initialized      = false;
boolean scene7Initialized      = false;
boolean scene8Initialized      = false;
boolean sceneCreditInitialized = false;

void runTimeline() {
  float t = (float) frameCount / FPS;

  // ── OPENING ──────────────────────────────
  if (t < S1_START) {
    if (!openingInitialized) {
      initOpening();
      openingInitialized = true;
    }
    scene1Initialized = false;
    drawSceneOpening(t);

  // ──CENE 1 ──────────────────────────────
  } else if (t < S2_START) {
    if (!scene1Initialized) {
      sceneTime        = millis();
      doctor1Played    = false;
      bsScene1Played   = false;
      scene1Initialized = true;
    }
    scene2Initialized = false;
    drawScene1(t - S1_START);

  // ── SCENE 2 ──────────────────────────────
  } else if (t < S3_START) {
    if (doctor1 != null && doctor1.isPlaying()) { doctor1.amp(0); doctor1.stop(); }
    if (!scene2Initialized) {
      sceneTime         = millis();
      doctorPlayed      = false;
      bgScene2Played    = false;
      scene2Initialized = true;
    }
    drawScene2(t);

  // ── SCENE 3 ──────────────────────────────
  } else if (t < S4_START) {
    if (doctorVoice != null && doctorVoice.isPlaying()) { doctorVoice.amp(0); doctorVoice.stop(); }
    if (!scene3Initialized) {
      initScene3();
      scene3StartTime   = millis();
      scene3Voice.play();
      scene3Initialized = true;
    }
    scene4Initialized = false;
    drawScene3(t - S3_START);

  // ── SCENE 4 ──────────────────────────────
  } else if (t < S5_START) {
    if (!scene4Initialized) {
      sceneTime             = millis();
      doctorPlayed          = false;
      grandpaCoughPlayed    = false;
      grandpaComplainPlayed = false;
      smokerExcusePlayed    = false;
      scene4Initialized     = true;
    }
    scene5Initialized = false;
    drawScene4Halte(t - S4_START);

  // ── SCENE 5 ──────────────────────────────
  } else if (t < S6_START) {
    if (!scene5Initialized) {
      scene5StartTime   = millis();
      scene5Voice.play();
      t_anim            = 0;
      efekPasif         = 0;
      scene5Initialized = true;
    }
    scene6Initialized = false;
    drawScene5(t - S5_START);

  // ── SCENE 6 ──────────────────────────────
  } else if (t < S7_START) {
    if (!scene6Initialized) {
      scene6StartTime   = millis();
      scene6VoicePlayed = false;
      zoom              = 1.0;
      targetZoom        = 1.0;
      scene6Initialized = true;
    }
    scene7Initialized = false;
    drawScene6Halte(t - S6_START);

  // ── SCENE 7 ──────────────────────────────
  } else if (t < S8_START) {
    if (!scene7Initialized) {
      scene7StartTime   = millis();
      scene7VoicePlayed = false;
      scene7Initialized = true;
    }
    scene8Initialized = false;
    drawScene7(t - S7_START);

  // ── SCENE 8 (FINAL) ──────────────────────
  } else if (t < S_CREDIT_START) {
    if (!scene8Initialized) {
      finalSceneTime    = millis();
      finalDoctorPlayed = false;
      fadeAlpha         = 0;
      isFadeOut         = false;
      scene8Initialized = true;
    }
    sceneCreditInitialized = false;
    drawScene8Final(t - S8_START);

  // ── SCENE CREDIT ─────────────────────────
  } else {
    if (!sceneCreditInitialized) {
      creditPosY             = 0;
      creditStartTime        = millis();
      laguRokokPlayed        = false;
      batukCreditPlayed      = false;
      masRokokCreditPlayed   = false;
      sceneCreditInitialized = true;
    }
    drawSceneCredit(t - S_CREDIT_START);
  }

  drawFade(t);
}

// =============================================
// FADE OVERLAY
// =============================================
void drawFade(float t) {
  int alpha = 0;
  if      (t >= S_OPENING_END && t < S1_START)      alpha = (int) map(t, S_OPENING_END, S1_START,       0, 255);
  else if (t >= S1_END        && t < S2_START)       alpha = (int) map(t, S1_END,        S2_START,       0, 255);
  else if (t >= S2_END        && t < S3_START)       alpha = (int) map(t, S2_END,        S3_START,       0, 255);
  else if (t >= S3_END        && t < S4_START)       alpha = (int) map(t, S3_END,        S4_START,       0, 255);
  else if (t >= S4_END        && t < S5_START)       alpha = (int) map(t, S4_END,        S5_START,       0, 255);
  else if (t >= S5_END        && t < S6_START)       alpha = (int) map(t, S5_END,        S6_START,       0, 255);
  else if (t >= S6_END        && t < S7_START)       alpha = (int) map(t, S6_END,        S7_START,       0, 255);
  else if (t >= S7_END        && t < S8_START)       alpha = (int) map(t, S7_END,        S8_START,       0, 255);
  else if (t >= S8_END        && t < S_CREDIT_START) alpha = (int) map(t, S8_END,        S_CREDIT_START, 0, 255);

  if (alpha > 0) {
    noStroke();
    fill(0, alpha);
    rect(0, 0, width, height);
  }
}
