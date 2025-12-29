-keep class com.github.chinloyal.pusher_client.** { *; }
-keep class com.google.android.gms.** { *; }
-keep class com.google.maps.android.** { *; }
-dontwarn com.google.android.gms.**
-dontwarn com.google.maps.android.**
-keep class com.jonataslaw.getx.** { *; }
-keep class com.jonataslaw.get_storage.** { *; }
-keepclassmembers class * extends com.jonataslaw.getx.controller.GetxController {
    <fields>;
    <methods>;
}
