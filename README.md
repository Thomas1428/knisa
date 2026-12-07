# تشغيل الموقع (مجاني، حوالي ١٥ دقيقة)

1. **Supabase**: اعمل حساب على supabase.com وأنشئ Project جديد.
2. افتح SQL Editor، والصق محتوى `setup.sql` بعد ما تغيّر `ADMIN_EMAIL` (٣ أماكن) لبريدك، وشغّله.
3. من Project Settings > API انسخ `Project URL` و `anon public key`.
4. افتح `index.html` وحط القيم في `CFG`: الرابط والمفتاح وبريدك في `admin`.
5. **الاستضافة**: ارفع مجلد الموقع على Netlify (Drop) أو Cloudflare Pages أو Vercel. هتاخد رابط عام.
6. افتح الموقع، سجّل حساب ببريدك (أكّده من الإيميل)، وادخل. هيظهر لك نموذج "إضافة لحن جديد" ترفع منه الصوت والبيانات.
