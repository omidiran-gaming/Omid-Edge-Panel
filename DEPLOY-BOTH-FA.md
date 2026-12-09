# راهنمای انتشار هم‌زمان Omid Edge Panel روی Workers و Pages

این بسته دو خروجی جدا دارد؛ فایل‌های اصلی برنامه دست‌نخورده‌اند و فقط بستهٔ مخصوص Pages از فایل تنظیمات اشتباه Worker جدا شده است.

## ۱) انتشار روی Cloudflare Pages

ابتدا یک‌بار در ترمینال اجرا کن: `npx wrangler login` تا به حساب Cloudflare وارد شوی.

در ویندوز PowerShell را در پوشهٔ اصلی پروژه باز کن و اجرا کن:

```powershell
.\deploy-pages.ps1
```

یا وارد پوشهٔ `Pages-Deploy` شو و دستور زیر را اجرا کن:

```powershell
npx wrangler pages deploy . --project-name omidiran35-bwv
```

نام `omidiran35-bwv` از آدرس Pages پیش‌فرض داخل سورس (`omidiran35-bwv.pages.dev`) برداشته شده است. اگر نام پروژهٔ فعلی Pages در داشبورد متفاوت است، همان نام دقیق را در دستور قرار بده.

**مهم:** دستور Pages باید از داخل `Pages-Deploy` اجرا شود؛ فایل `wrangler.toml` ریشه، مخصوص Worker است و نباید در پوشهٔ خروجی Pages قرار بگیرد.

## ۲) انتشار روی Cloudflare Workers

**قبل از Deploy:** در فایل `wrangler.toml` بخش `[[kv_namespaces]]` را از حالت کامنت خارج کن و `id` واقعی KV فعلی را وارد کن. فایل فعلی این شناسه را ندارد؛ `keep_vars = true` فقط متغیرهای داشبورد را حفظ می‌کند و جای تعریف KV binding را نمی‌گیرد. تا وقتی شناسهٔ KV را وارد نکرده‌ای، Deploy نکن.

نمونه:

```toml
[[kv_namespaces]]
binding = "KV"
id = "YOUR_EXISTING_KV_NAMESPACE_ID"
```

سپس در PowerShell از پوشهٔ اصلی اجرا کن:

```powershell
.\deploy-worker.ps1
```

یا مستقیم:

```powershell
npx wrangler deploy --config .\wrangler.toml
```

فایل ریشهٔ `wrangler.toml` عمداً تنظیم Worker را حفظ کرده است:

```toml
name = "omid-edge-panel"
main = "_worker.js"
compatibility_date = "2025-11-04"
keep_vars = true
```

## ۳) تنظیمات الزامی هر دو سرویس

برای اینکه پنل در هر دو آدرس درست کار کند، در تنظیمات Worker و Pages این موارد را جداگانه تنظیم کن:

- متغیر محیطی `ADMIN` با همان رمز مدیریت.
- KV Namespace binding با نام دقیق `KV`.
- Worker را در `wrangler.toml` و Pages را در داشبورد به **همان KV Namespace ID** وصل کن تا اطلاعات پنل و تنظیمات مشترک بماند.
- مقدار Compatibility Date را روی `2025-11-04` بگذار.

مکان تنظیمات:
- Worker: Settings → Bindings → KV Namespace، و Settings → Variables and Secrets.
- Pages: Settings → Functions → KV namespace bindings، و Settings → Variables and Secrets.

اگر Pages را با نامی غیر از `omidiran35-bwv` ساخته‌ای، در Worker متغیر `PAGES_URL` را هم به آدرس واقعی Pages تغییر بده؛ مثلاً `https://YOUR-PROJECT.pages.dev`.

## نکات

- این دو Deploy مستقل‌اند؛ اجرای یکی جای دیگری را به‌روزرسانی نمی‌کند.
- Pages به‌صورت خودکار binding استاتیک `ASSETS` را برای `_worker.js` فراهم می‌کند.
- Worker مستقل به‌صورت پیش‌فرض `PAGES_URL` را به `https://omidiran35-bwv.pages.dev` ارجاع می‌دهد.
- رمز `ADMIN`، توکن‌ها و اطلاعات محرمانه را داخل فایل‌های عمومی پروژه یا متغیرهای متنی داخل کد قرار نده.
- انتشار واقعی از داخل این محیط انجام نشده؛ این بسته برای انتشار از حساب Cloudflare خودت آماده شده است.
