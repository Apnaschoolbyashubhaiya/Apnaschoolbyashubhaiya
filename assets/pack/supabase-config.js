// ============================================================
// Apna School by Ashu Bhaiya — Supabase Config
// ============================================================
// YAHAN APNI KHUD KI values dalo (guide: README-SUPABASE.md Step 5-6):
//   Supabase Dashboard > apna project > Project Settings > API
//   - Project URL  -> neeche SUPABASE_URL ki jagah paste karo
//   - anon public key -> neeche SUPABASE_ANON_KEY ki jagah paste karo
// Anon key PUBLIC hoti hai — RLS (schema.sql) hi likhne se rokta hai,
// isliye ise yahan dalna safe hai. service_role wali SECRET key
// KABHI yahan mat dalo, kabhi GitHub par public mat karo.
// Values badalne ke baad files ko GitHub par upload karo — Vercel
// site ko khud redeploy kar dega. Vercel Environment Variables ki
// is static site ke liye zaroorat NAHI hai.
// ============================================================
window.SUPABASE_URL = "https://rjjkojekkepyscknagvb.supabase.co";
window.SUPABASE_ANON_KEY = "sb_publishable_KLIiDEX04UcrjuCSvdg5hg_vsIidVdi";
