# Supabase Setup Guide — Apna School by Ashish Bhaiya

Namaste Ashish Bhaiya! 🙏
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

## Step 6: Keys Vercel me dalo
1. Apne **Vercel** account me apna project kholo (project banana README-SETUP.md me hai).
2. **Settings** > **Environment Variables** kholo.
3. Do variables add karo:
   - Name: `NEXT_PUBLIC_SUPABASE_URL` — Value: Step 5 wala Project URL
   - Name: `NEXT_PUBLIC_SUPABASE_ANON_KEY` — Value: Step 5 wali anon key
4. **Save** karo.

## Step 7: Redeploy karo
1. Vercel me **Deployments** tab kholo.
2. Sabse upar wale deployment ke **⋯** menu se **Redeploy** dabao.
3. 1–2 minute me site dobara live ho jayegi — ab Admin se upload kiya gaya har PDF Supabase me hamesha ke liye save hoga, aur har student ko dikhega.

---

## Kaise pata chalega sab sahi hua?
- Website ke Admin Panel > Settings me status dekho.
- Agar keys sahi lagi hain to "Supabase connected" dikhega.
- Agar "Supabase connected nahi hai" dikhe, to iska matlab keys abhi nahi lagi ya galat lagi hain — Step 5–7 dobara check karo. Tab tak website local test mode me chalti hai, jo sirf testing ke liye hai, asli live data ke liye nahi.

## Dhyaan rahe
- `service_role` wali secret key **kabhi** website me mat dalna. Sirf **anon public key** use hoti hai.
- Keys sirf Vercel ke Environment Variables me dalo — GitHub code me kabhi mat likho.
- Sab kuchh free plan par chalta hai. Paise nahi lagte.
