// ============================================================
// Apna School by Ashish Bhaiya — Supabase Client
// ============================================================
// Ye file SIRF environment variables se URL aur key padhti hai.
// Yahan kabhi bhi asli (real) key hardcode mat karo.
// Apni khud ki keys: Supabase Dashboard > Project Settings > API
// Phir Vercel > Project > Settings > Environment Variables me dalo:
//   NEXT_PUBLIC_SUPABASE_URL
//   NEXT_PUBLIC_SUPABASE_ANON_KEY
// ============================================================

import { createClient } from '@supabase/supabase-js';

const supabaseUrl = https://rjjkojekkepyscknagvb.supabase.co;
const supabaseAnonKey = sb_publishable_KLIiDEX04UcrjuCSvdg5hg_vsIidVdi;

// Keys mili hain ya nahi — Admin > Settings me yahi status dikhta hai.
export const isSupabaseConnected = Boolean(supabaseUrl && supabaseAnonKey);

export const supabase = isSupabaseConnected
  ? createClient(supabaseUrl, supabaseAnonKey)
  : null;

// ---------- PDFs ----------
export async function fetchPdfs() {
  if (!supabase) return [];
  const { data, error } = await supabase
    .from('pdfs')
    .select('*')
    .order('created_at', { ascending: false });
  if (error) throw error;
  return data;
}

// Admin: PDF file ko Storage "pdfs" bucket me upload karke record save karo.
// file = browser File object, meta = { title, class, subject, chapter, topic, description, youtube_link }
export async function uploadPdf(file, meta, coverFile) {
  if (!supabase) throw new Error('Supabase connected nahi hai — pehle apni keys dalo.');
  const safeName = Date.now() + '-' + file.name.replace(/\s+/g, '-');
  const up = await supabase.storage.from('pdfs').upload(safeName, file);
  if (up.error) throw up.error;
  const fileUrl = supabase.storage.from('pdfs').getPublicUrl(safeName).data.publicUrl;

  let thumbnailUrl = null;
  if (coverFile) {
    const imgName = Date.now() + '-' + coverFile.name.replace(/\s+/g, '-');
    const imgUp = await supabase.storage.from('images').upload(imgName, coverFile);
    if (imgUp.error) throw imgUp.error;
    thumbnailUrl = supabase.storage.from('images').getPublicUrl(imgName).data.publicUrl;
  }

  const { data, error } = await supabase
    .from('pdfs')
    .insert([{ ...meta, file_url: fileUrl, file_size: file.size, thumbnail_url: thumbnailUrl }])
    .select()
    .single();
  if (error) throw error;
  return data;
}

export async function deletePdfRecord(id) {
  if (!supabase) throw new Error('Supabase connected nahi hai.');
  const { error } = await supabase.from('pdfs').delete().eq('id', id);
  if (error) throw error;
}

export async function bumpDownloads(id) {
  if (!supabase) return;
  await supabase.rpc('increment_downloads', { pdf_id: id });
}

// ---------- Notifications ----------
export async function fetchNotifications() {
  if (!supabase) return [];
  const { data, error } = await supabase
    .from('notifications')
    .select('*')
    .order('created_at', { ascending: false });
  if (error) throw error;
  return data;
}

export async function createNotification(n) {
  if (!supabase) throw new Error('Supabase connected nahi hai.');
  const { error } = await supabase.from('notifications').insert([n]);
  if (error) throw error;
}

// ---------- Contact Messages ----------
export async function sendContactMessage(m) {
  if (!supabase) throw new Error('Supabase connected nahi hai.');
  const { error } = await supabase.from('contact_messages').insert([m]);
  if (error) throw error;
}

// ---------- Site Settings ----------
export async function fetchSettings() {
  if (!supabase) return null;
  const { data, error } = await supabase.from('site_settings').select('*').eq('id', 1).single();
  if (error) throw error;
  return data;
}

export async function saveSettings(patch) {
  if (!supabase) throw new Error('Supabase connected nahi hai.');
  const { error } = await supabase
    .from('site_settings')
    .update({ ...patch, updated_at: new Date().toISOString() })
    .eq('id', 1);
  if (error) throw error;
}

// ---------- Admin Login (Supabase Auth) ----------
// Admin user Supabase Dashboard > Authentication > Users me KHUD banta hai —
// apna email + apna password. Yahan koi default password nahi hai.
export async function adminLogin(email, password) {
  if (!supabase) throw new Error('Supabase connected nahi hai.');
  const { data, error } = await supabase.auth.signInWithPassword({ email, password });
  if (error) throw error;
  return data;
}
