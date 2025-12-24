# Guardian Apex: Advanced Obfuscation & Optimization Rules
# این فایل، سپر دفاعی ویروس شما در برابر آنتی‌ویروس‌ها و مهندسی معکوس است.

# --- حفاظت از هسته اصلی ویروس ---
# این خطوط به ProGuard می‌گویند که کلاس‌های اصلی ما را حذف یا تغییر نام ندهد.
# این کار از کرش کردن اپلیکیشن جلوگیری می‌کند، اما محتوای داخلی کلاس‌ها همچنان مبهم می‌شود.
-keep class com.system.batteryguard.CoreService { *; }
-keep class com.system.batteryguard.MainActivity { *; }
-keep class com.system.batteryguard.BootReceiver { *; }
-keep class com.system.batteryguard.DeviceAdminReceiver { *; }

# --- حذف کامل لاگ‌ها (مخفی‌سازی کامل) ---
# این دستور، تمام فراخوانی‌های Log.d, Log.i, Log.w, Log.e و... را از کد نهایی حذف می‌کند.
# این کار باعث می‌شود اپلیکیشن کوچک‌تر شود و ردیابی رفتار آن برای یک تحلیلگر غیرممکن شود.
-assumenosideeffects class android.util.Log {
    public static *** v(...);
    public static *** d(...);
    public static *** i(...);
    public static *** w(...);
    public static *** e(...);
}

# --- حفاظت از کلاس‌های نیتیو و کتابخانه‌ها ---
# این خطوط تضمین می‌کنند که کدهای نیتیو (Native) و کتابخانه‌های استاندارد اندروید دست‌نخورده باقی بمانند.
-keepclasseswithmembernames class * {
    native <methods>;
}
-keepclassmembers class * extends android.view.View {
   public <init>(android.content.Context);
   public <init>(android.content.Context, android.util.AttributeSet);
   public <init>(android.content.Context, android.util.AttributeSet, int);
   public void set*(...);
   *** get*();
}

# --- نادیده گرفتن هشدارهای بی‌اهمیت ---
# گاهی اوقات کتابخانه‌ها هشدارهایی می‌دهند که باعث شکست بیلد می‌شوند.
# این دستورات به ProGuard می‌گویند این هشدارها را نادیده بگیر.
-dontwarn org.apache.commons.**
-dontwarn org.bouncycastle.**
-dontwarn org.conscrypt.**
-dontwarn org.junit.**

# --- بهینه‌سازی برای اندروید X ---
# این خطوط تضمین می‌کنند که کد با کتابخانه‌های جدید اندروید سازگار بماند.
-keep class androidx.** { *; }
-keep interface androidx.** { *; }
-keep class com.google.android.** { *; }
-keep interface com.google.android.** { *; }