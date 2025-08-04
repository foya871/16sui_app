-keep public class **.R$*{
   public static final int *;
}


-keep class com.uc.** { *; }

-keep class com.efs.** { *; }

-keep class org.repackage.** {*;}

-keep class com.uyumao.** { *; }

-keepclassmembers class * {
   public <init> (org.json.JSONObject);
}

-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}
-keep class okhttp3.** { *; }
-dontwarn okhttp3.**