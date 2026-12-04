# Supabase Setup Guide — Apna School by Ashu Bhaiya

Namaste Ashu Bhaiya! 🙏
Ye guide bilkul simple bhasha me hai. Ek-ek step follow karo, website ka database taiyaar ho jayega. **Scope: Sirf Maths, sirf Class 11 aur 12 (Science stream)** — isiliye schema.sql me classes sirf 11 aur 12 hain aur subject sirf Maths hai.

**Sabse zaroori baat:** Har account aur har key **aapki apni** hogi. Apna khud ka Supabase account banao, apni khud ki keys use karo. Koi aur aapke liye account nahi banayega, aur koi ready-made key kahin nahi milegi — apni key hi asli key hai.

Supabase kya hai? Ye ek free online "almari" (database + storage) hai jahan website ke saare PDF, notifications aur settings hamesha ke liye save rehte hain — website refresh ho ya band ho, data nahi udta.

---

## Step 1: Apna free Supabase account banao
1. Browser me **supabase.com** kholo.
2. **Start your project** par click karo aur apne email/Google se **apna account** banao (bilkul free hai).
3. **New Project** dabao.
4. Project ka naam rakho: `apna-school`
5. Ek **Database Password** khud banao aur use kahin likh kar rakh lo (ye aapka apna password hai).
6. Region me **Singapore** ya jo sabse paas ho, wo chuno.
7. **Create new project** dabao. 1–2 minute me project taiyaar ho jayega.

## Step 2: Tables banao (schema.sql run karo)
1. Left side menu me **SQL Editor** kholo.
2. **+ New query** dabao.
3. Is pack ki file **`schema.sql`** ko kholo, poora copy karo, SQL Editor me paste karo.
4. **Run** dabao.
5. "Success" aaya matlab saari tables ban gayi — pdfs, notifications, classes, subjects, chapters, topics, site_settings, contact_messages.

> **Agar ye error aaye — `ERROR: 42P10: there is no unique or exclusion constraint matching the ON CONFLICT specification`:** iska matlab tables pehle se bani hui hain bina unique constraint ke (jaise Table Editor se manual bani hon). Ghabrao mat, tables delete karne ki zaroorat **nahi** hai — ye FIXED `schema.sql` usi haalat me bhi chalega, kyunki isme `ON CONFLICT` ki jagah safe inserts hain. Bas isi file ko dobara Run karo.
>
> **Agar ye error aaye — `ERROR: 42703: column "id" referenced in foreign key constraint does not exist`:** iska matlab us project me `chapters` table pehle se bani hai, lekin usme `id` column hi nahi hai (manual bani ya kisi aur app ki table). Sirf code run karke test karna ho to **naye khaali project** me run karo — wahan Success aayega. Usi dusre project me chalana ho to isi FIXED `schema.sql` (v4) ko dobara Run karo — ye missing columns khud jod dega, purana data bhi nahi mitega. Lekin agar us dusre project me kisi aur website ki tables hain, to behtar hai usi me ye schema mat chalao, naya khaali project banao.

## Step 3: Storage buckets banao (PDF aur images ke liye)
`schema.sql` buckets khud bana deta hai. Phir bhi check kar lo:
1. Left menu me **Storage** kholo.
2. Wahan do buckets dikhne chahiye: **`pdfs`** aur **`images`** — dono **Public** hone chahiye.
3. Agar na dikhe to **New bucket** se khud banao: naam `pdfs`, Public wala option ON. Phir `images` ke liye bhi waisa hi karo.

## Step 4: Apna Admin user banao (apna email + apna password)
1. Left menu me **Authentication** > **Users** kholo.
2. **Add user** > **Create new user** dabao.
3. **Apna email** aur **apna khud ka strong password** dalo. (Yahi tumhara Admin login hoga — website ke `/admin` page par yahi chalega.)
4. **Create user** dabao.
> Note: Website par students ke liye koi signup nahi hai. Admin login sirf tumhare liye hai, aur website par kahin Admin ka link nahi dikhta — sirf direct `/admin` URL se khulta hai.

## Step 5: Apni keys copy karo
1. Left menu me neeche **Project Settings** (gear icon) > **API** kholo.
2. Wahan do cheezein milegi:
   - **Project URL** — kuchh aisa: `https://xxxxx.supabase.co`
   - **anon public key** — lambi si key (`eyJ...` se shuru hoti hai)
3. Dono ko copy karke rakh lo. **Ye tumhari apni keys hain — kisi ke saath share mat karo.**

## Step 6: Keys config file me dalo (Vercel env vars NAHI — FIX 27 Nov 2026)
> **Purani galti:** pehle guide Vercel > Environment Variables me `NEXT_PUBLIC_...` dalne ko kehti thi. Ye static site hai (Vercel Preset: Other, koi build nahi) — env vars yahan kaam hi nahi karte, isliye site hamesha "Supabase connected nahi hai" dikhati thi.
>
> **Sahi tareeka:** `assets/pack/supabase-config.js` file kholo aur Step 5 wali values paste karo:
> - `window.SUPABASE_URL = "https://xxxxx.supabase.co";`
> - `window.SUPABASE_ANON_KEY = "eyJ...";`
> `service_role` wali secret key **kabhi** yahan mat dalo — sirf anon key.

## Step 7: GitHub par upload karo — Vercel khud redeploy kar dega
1. Badli hui files (`index.html` + poora `assets` folder, khaas taur par `assets/pack/supabase-config.js`) ko apne GitHub repository me upload karo.
2. Vercel site ko khud-ba-khud dobara live kar dega (1–2 minute).
3. Ab Admin se upload kiya gaya har PDF Supabase me hamesha ke liye save hoga, aur har student ko dikhega.

> **SQL dobara run karna ho to:** FIXED `schema.sql` dobara bhi chalega. Purane schema se ye error aata tha — `policy "public read classes" for table "classes" already exists` — kyunki `CREATE POLICY` me `IF NOT EXISTS` nahi hota. Fixed file me har policy se pehle `DROP POLICY IF EXISTS` hai, isliye Run dobara dabane par bhi Success aayega.

---

## Kaise pata chalega sab sahi hua?
- Website ke Admin Panel > Settings me status dekho.
- Agar keys sahi lagi hain to "Supabase connected hai ✓" dikhega.
- Agar "Supabase connected nahi hai" dikhe, to iska matlab `supabase-config.js` me keys abhi nahi lagi ya galat lagi hain — Step 5–7 dobara check karo. Vercel Environment Variables check karne se kuch nahi hoga. Tab tak website local test mode me chalti hai, jo sirf testing ke liye hai, asli live data ke liye nahi.

## Dhyaan rahe
- `service_role` wali secret key **kabhi** website me mat dalna. Sirf **anon public key** use hoti hai.
- Keys sirf Vercel ke Environment Variables me dalo — GitHub code me kabhi mat likho.
- Sab kuchh free plan par chalta hai. Paise nahi lagte.
