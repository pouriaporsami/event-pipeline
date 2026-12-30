# Event quality

فایل index.html را مستقیم در مرورگر باز کن.

فایل run.py را از قسمت ساخت ورودی دنبال کن. داخل پوشه پروژه پس از نصب پایتون ۳٫۱۲ و ساخت محیط مجازی، python -m pip install -r requirements.txt و سپس python run.py را اجرا کن. در analysis.sql نام ستون‌ها و ترتیب گروه‌بندی را با results.csv تطبیق بده. اعداد metrics.json مربوط به داده مصنوعی هستند. برای کنترل تکرارپذیری python test_report.py را بزن.

## تمرین جلسه مصاحبه

یک شناسه تکراری به فایل ورودی اضافه کن و اجرا را تکرار کن. نتیجه باید ثابت بماند و قرنطینه بیشتر شود. فرق بارگذاری مجدد کامل با پردازش افزایشی را بگو.

## ارائه در ۹۰ ثانیه

ابتدا مسئله را با یک مثال بیان کن، مسیر بالا را نشان بده و به یک تصمیم فنی و محدودیتش اشاره کن. بعد کد همان قسمت را باز کن. تغییر شخصی خودت را جدا از کار تولیدشده با کمک هوش مصنوعی معرفی کن.

**سؤال پیشنهادی کارفرما** — How many valid, unique checkout events reach the reporting table?

**نکته برای پاسخ انگلیسی** — The input is a reproducible JSONL feed. Invalid IDs, channels and nonpositive cent amounts are quarantined. First valid occurrence wins. Each run replaces the snapshot in a transaction.

**معیار بازبینی** — Run twice with identical input and verify the same CSV and metrics. Try the filter in the saved report.

**نتیجه اجرای نمونه** — Input = 1024 | Loaded = 1000 | Rejected = 24. Synthetic example only.
