# Omid Edge Panel — GitHub-ready source

**OMIDIRAN · Free For All**

Repository: https://github.com/omidiran-gaming/Omid-Edge-Panel  
Telegram: https://t.me/omid_gamingORG  
YouTube: https://www.youtube.com/@omid_Gaming

این ساختار برای نگهداری سورس اصلی در ریشهٔ مخزن GitHub آماده شده است. بستهٔ انتشار فقط دو روش استقرار پشتیبانی‌شده را نگه می‌دارد: Worker مستقل با Direct Upload و Cloudflare Pages Advanced Mode.

## ساختار مخزن

```text
Omid-Edge-Panel/
├── worker.js
├── README.md
├── CHANGELOG
├── RELEASE-VERSION.txt
├── TEST-RESULTS.md
├── SHA256SUMS.txt
└── Cloudflare Pages/
    └── Cloudflare-Pages-Advanced-Mode.zip
```

## 1. Cloudflare Workers — Dashboard Direct Upload

فایل `worker.js` در ریشه، نسخهٔ مستقل و کامل Worker است. در Cloudflare Dashboard وارد Workers & Pages شو، Worker موردنظر را باز کن، از **Edit Code** کد `worker.js` را جایگزین کن و Deploy بزن.

- Secret: `ADMIN`
- KV binding: `KV`
- Binding به نام `ASSETS` لازم نیست.
- برای به‌روزرسانی‌های بعدی نیز کافی است همین فایل را در ویرایشگر Worker جایگزین کنی.

## 2. Cloudflare Pages — Advanced Mode

فایل `Cloudflare Pages/Cloudflare-Pages-Advanced-Mode.zip` را استخراج کن. دستورالعمل کامل در `README-PAGES-FA.md` داخل بسته است. پوشهٔ `pages-project`، Build output directory است و Build command باید خالی بماند.

تنظیمات لازم:

- Secret با نام `ADMIN`
- KV Namespace binding با نام دقیق `KV`

این بسته از Pages Advanced Mode و فایل `_worker.js` استفاده می‌کند. مسیرهای Admin، Login و صفحات خطا همگام با نسخهٔ Worker ریشه هستند.

## تنظیمات مشترک

- Secret: `ADMIN`
- KV binding name: `KV`
- در Worker Direct Upload نیازی به `ASSETS` نیست.

## Version display and release updates

The Admin panel reads the latest online Worker version from this repository's root `worker.js`. The source URL is `https://raw.githubusercontent.com/omidiran-gaming/Omid-Edge-Panel/refs/heads/main/worker.js`.

For a new release, update the `Version` constant on the first line of the root `worker.js` using the format `YYYY-MM-DD HH:MM:SS`, then update the Pages package's `_worker.js` version constant to the same value, update `RELEASE-VERSION.txt` and `CHANGELOG`, and commit the release. The Admin panel's Latest Version indicator will then read the new value automatically from GitHub. The currently deployed Worker / Pages deployment must also be updated to show the matching Current Version.

## قابلیت‌های نسخه

- عنوان OMID-IRAN PANEL، افکت رعدوبرق، Backup & Restore در سربرگ و Ping زنده.
- انتخاب‌گرهای native برای ECH با DNSهای Google، Cloudflare و گزینه‌های تکمیلی.
- FinalMask & Cipher Suites و Advanced Network & Security با استایل یکپارچه.
- مدیریت پاسخ API و خطاهای HTTP با نمایش پیام واقعی Provider تا حد امکان.
- حفظ هستهٔ اصلی Worker، مسیرهای تونل، پروتکل‌ها و attribution upstream.

## وضعیت تست

Syntax فایل Worker مستقیم، Worker مخصوص Pages، اسکریپت‌های درون Admin، سلامت ZIPها و همگامی صفحات بررسی محلی شده‌اند. تست واقعی Deploy در حساب Cloudflare، ورود با ADMIN، KV، Backup/Restore، Ping، Tunnel/WebSocket، ECH و سازگاری کلاینت‌ها باید در محیط Cloudflare انجام شود. جزئیات بررسی‌ها در `TEST-RESULTS.md` آمده است.

## License and attribution

This repository retains upstream license and attribution notices embedded in the source. Refer to the upstream EdgeTunnel project: https://github.com/cmliu/edgetunnel
