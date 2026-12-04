// ============================================================
// Apna School by Ashu Bhaiya — Supabase Client (FIXED 27 Nov 2026)
// ============================================================
// Purani galti: is file me `import ... from '@supabase/supabase-js'`
// aur `process.env.NEXT_PUBLIC_...` tha — ye static site (Vercel
// Preset: Other, koi build nahi) par kabhi nahi chalta, aur
// index.html is file ko load hi nahi karta tha.
// Fix: site ab CDN se supabase-js load karti hai aur keys
// assets/pack/supabase-config.js se padhti hai. Ye file ab wahi
// tareeka dikhati hai — reference ke liye rakhi hai.
// Apni keys: Supabase Dashboard > Project Settings > API se copy
// karke supabase-config.js me dalo. service_role key kabhi mat dalo.
// ============================================================
// Browser me use (index.html me CDN + config load hone ke baad):
//   var sb = window.supabase.createClient(window.SUPABASE_URL, window.SUPABASE_ANON_KEY);
//   sb.from('pdfs').select('*').order('created_at', { ascending: false })
//     .then(function(res){ if (res.error) throw res.error; console.log(res.data); });
// Admin login (Supabase Auth — user Dashboard > Authentication > Users
// me KHUD banta hai, apna email + apna password):
//   sb.auth.signInWithPassword({ email: email, password: password });
// PDF upload:
//   sb.storage.from('pdfs').upload(safeName, file)
//     .then(function(){ return sb.storage.from('pdfs').getPublicUrl(safeName).data.publicUrl; });
// ============================================================
