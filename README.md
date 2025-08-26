# vizit dar manzel - Starter

این یک پروژه استارتر Flutter برای اپلیکیشن **vizit dar manzel** است.

## محتویات
- `lib/main.dart` : کد اولیه صفحه Home (RTL)
- `pubspec.yaml` : تنظیمات پروژه و آیکون لانچر
- `assets/icon/app_icon.png` : آیکون نمونه
- `.github/workflows/flutter-android.yml` : ورک‌فلو برای تولید APK با GitHub Actions
- `android/key.properties` : قالب فایل key.properties برای امضا

## راهنمای سریع (بدون نصب Android Studio)
1. ایجاد یک مخزن در GitHub (repository).
2. آپلود محتویات این پوشه (همه فایل‌ها) به مخزن.
3. در GitHub → Settings → Secrets → Actions اضافه کنید:
   - `ANDROID_KEYSTORE_B64` : محتوای base64 فایلتان `release.keystore`
   - `ANDROID_KEYSTORE_PASSWORD`
   - `ANDROID_KEY_ALIAS`
   - `ANDROID_KEY_PASSWORD`
4. در پوشه `.github/workflows`، ورکفلو به‌طور خودکار قبل از بیلد دستور `flutter create .` را اجرا می‌کند تا فایل‌های پلتفرم ایجاد شود، سپس APK را می‌سازد.
5. به تب **Actions** رپو بروید و Workflow را اجرا کنید؛ بعد از اتمام، از تب Artifacts می‌توانید `vizitdarmanzel-apk` را دانلود کنید.

> اگر می‌خواهید من فایل keystore را هم برایت بسازم و base64 آن را بدهم تا مستقیم به عنوان Secret قرار دهی، بگو تا بسازم (ولی توصیه می‌کنم پسورد را امن انتخاب کنی).