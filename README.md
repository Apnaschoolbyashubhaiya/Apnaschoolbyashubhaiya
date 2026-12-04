# Apna School Website — Poori Setup Guide (Step by Step)

Namaste Ashu Bhaiya! 🙏
Aapki website **"Apna School by Ashu Bhaiya"** taiyaar hai. **Scope: Sirf Maths, sirf Class 11 aur 12 (Science stream)** — Ashu Bhaiya sirf Maths padhate hain, sirf inhi do classes ke Science stream students ko. Is guide ko ek-ek step follow karo, website aapke apne accounts par live ho jayegi. Coding ki bilkul zaroorat nahi hai — bas copy-paste aur click-click hai.

## Sabse pehle ye samajh lo
- Har account **aapka apna** hoga — GitHub bhi aapka, Vercel bhi aapka, Supabase bhi aapka.
- Har password aur har key **aap khud banaoge**. Koi aapke liye account nahi banayega, aur kahin koi ready-made key nahi milti.
- Sab kuchh **bilkul free** hai. Ek bhi paisa nahi lagega.
- Kul time: lagbhag 30–45 minute.

Aapko ye files mili hain:
| File | Kaam |
|---|---|
| `index.html` | Poori website (yahi asli file hai) |
| `assets/logo.jpg` | Aapka logo |
| `assets/pack/schema.sql` | Database banane wali file |
| `assets/pack/supabase.js` | Supabase se jodne wali file |
| `assets/pack/env.example.txt` | Keys kahan dalni hain, uska namuna |
| `assets/pack/README-SUPABASE.md` | Supabase ki alag se poori guide |

---

## STEP 1 — Apna GitHub account banao aur files upload karo
GitHub wo jagah hai jahan website ki files rakhi jati hain.

1. Browser me **github.com** kholo.
2. **Sign up** karke **apna khud ka account** banao (apna email + apna password).
3. Login ke baad upar **+** wale nishan par click karke **New repository** chuno.
4. Repository ka naam rakho: `apna-school`
5. **Public** chuno aur **Create repository** dabao.
6. Ab **uploading an existing file** wale link par click karo.
7. Apne computer se website ki saari files (index.html aur assets folder) wahan drag karke daal do.
8. Neeche **Commit changes** dabao. Files save ho gayi!

## STEP 2 — Apna Vercel account banao aur site live karo
Vercel website ko internet par live karta hai — taaki students link khol sakein.

1. Browser me **vercel.com** kholo.
2. **Sign Up** dabao aur **Continue with GitHub** chuno — Vercel tumhare apne GitHub account se jud jayega.
3. **Add New… > Project** dabao.
4. Apni `apna-school` repository dikhegi — uske saamne **Import** dabao.
5. Settings aisi rakho:
   - **Framework Preset:** `Other`
   - **Build Command:** khaali chhodo
   - **Output Directory:** khaali chhodo
6. **Deploy** dabao. 1–2 minute me tumhari website live ho jayegi — tumhara link ye hai: `https://apnaschoolbyashubhaiya.vercel.app/`.
7. Wahi link apne YouTube videos ke description me aur students ke saath share karo. 🎉

> Jab bhi GitHub par file badloge, Vercel site ko khud-ba-khud dobara live kar dega.

## STEP 3 — Apna Supabase banao (taaki PDF hamesha save rahein)
Abhi website test mode me chalti hai. PDF ko **hamesha ke liye** save karne aur **sab students ko dikhane** ke liye apna free database jodo:

Iske liye is pack ki dusri guide kholo — **`README-SUPABASE.md`** — usme 7 aasan steps hain:
1. Apna free Supabase project banao.
2. SQL Editor me `schema.sql` run karo (tables ban jayengi).
3. Storage me `pdfs` aur `images` buckets Public banao.
4. Authentication me **apna admin user** banao — apna email + apna password.
5. Project Settings > API se **apni** URL aur anon key copy karo.
6. `assets/pack/supabase-config.js` me dono keys dalo (Step 5 wali URL + anon key).
7. Files ko GitHub par upload karo — Vercel khud redeploy kar dega. (Vercel Environment Variables ki zaroorat nahi — ye static site hai, wahan keys kaam nahi karti.)

Bas! Ab Admin Panel se upload kiya gaya har PDF hamesha ke liye save hoga.

## STEP 4 — Admin Panel kaise kholein?
- Website par kahin bhi Admin ka button ya link **nahi** dikhta (students ko dikhna bhi nahi chahiye).
- Browser me ye link kholo: `https://apnaschoolbyashubhaiya.vercel.app/#/admin`
  (Is preview wali copy me hash wala rasta hai: site ke link ke aakhir me `#/admin` lagao.)
- Pehli baar apna admin email/password set karo — wahi aage login ke liye chalega.
- Admin Panel se tum ye sab kar sakte ho:
  - Naya PDF upload (title, class, subject, chapter, topic, description, video link, cover image)
  - PDF edit / delete
  - Notification bhejna (bell 🔔 + home page banner par dikhta hai) — abhi publish ya aage ke liye schedule
  - Video link add karna
  - Nayi class / naya subject add karna
  - Logo badalna (ya default logo wapas lagana)
  - Home page ki heading, YouTube channel link, Telegram link, email badalna
  - Google/Bing verification code aur Google Analytics ID dalna
  - Contact form ke messages padhna
  - SEO files (sitemap.xml, robots.txt, llms.txt) download karna — naya PDF add hote hi ye khud update ho jate hain

## STEP 5 — SEO files lagao (Google me site dikhe, iske liye)
1. Admin Panel > **SEO Files** tab se `sitemap.xml`, `robots.txt` aur `llms.txt` download karo.
2. Teeno files ko GitHub repository me `index.html` ke saath wale folder (root) me upload karo.
3. Google Search Console (search.google.com/search-console) me apna khud ka account banakar site add karo, aur Admin > Settings me wahan mila verification code paste karo. Bing Webmaster Tools ke liye bhi waisa hi karo.

---

## Aam sawal
**Q. Kya students ko login karna padega?**
Nahi. Saare PDF bina login, bina payment, ek click me download hote hain.

**Q. Admin login students ko dikhega?**
Nahi. Kahin koi Admin link nahi hai. Sirf tum direct `/admin` URL se khol sakte ho.

**Q. Koi paisa lagega?**
Nahi. GitHub, Vercel aur Supabase — teeno ke free plan is website ke liye kaafi hain.

**Q. Keys ya password bhool gaya to?**
Supabase/Vercel/GitHub — har jagah "Forgot password" se apne email se reset kar sakte ho, kyunki saare accounts tumhare apne hain.

**Q. Logo badalna hai?**
Admin Panel > Settings > Website Logo — naya logo upload karo, ya "Default logo wapas lagao" dabao.

All the best, Ashu Bhaiya! Padhai sabke liye aasan bane — yahi Apna School ka mission hai. 📚

## Naya Section — Aaj Padhaya Gaya Notes (Today's Material)
- Home page par sabse upar ek section hai: **"Aaj Padhaya Gaya Notes — Today's Material"**, aur uska alag page bhi hai: site ke link ke aakhir me `#/today`.
- Aaj ki date par upload hua PDF wahan **apne aap** dikhta hai.
- Kisi purane PDF ko bhi aaj ke section me dikhana ho to Admin Panel me us PDF ko **Edit** karo aur **"Aaj ke Material me dikhao"** wala tick laga kar Save kar do.
- Agar aaj koi notes upload nahi hua hai to section me saaf likha aayega ki aaj ka notes abhi upload nahi hua hai — koi nakli notes nahi dikhega.
