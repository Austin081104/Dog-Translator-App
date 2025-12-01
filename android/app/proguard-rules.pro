###############################
# Flutter & Dart ProGuard Rules
###############################

# Keep Flutter classes
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.embedding.** { *; }
-dontwarn io.flutter.embedding.**

# Keep main activity
-keep class com.yourcompany.* { *; }
-keep class * extends android.app.Activity

###############################
# Networking (http, okhttp)
###############################
-dontwarn okhttp3.**
-keep class okhttp3.** { *; }
-keep class okio.** { *; }

# HTTP package support
-keep class com.example.** { *; }
-dontwarn com.example.**

###############################
# JSON Parsing (Dart models)
###############################
-keep class **.model.** { *; }
-keep class **.modal.** { *; }
-keep class **.models.** { *; }
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

-keep class org.json.** { *; }

###############################
# GetX Controllers
###############################
-keep class ** extends GetxController { *; }
-keep class ** extends GetxService { *; }

###############################
# SharedPreferences
###############################
-keep class androidx.datastore.** { *; }
-keep class android.content.SharedPreferences { *; }

###############################
# Connectivity Plus
###############################
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

###############################
# Retrofit / Gson (if used later)
###############################
-keep class retrofit2.** { *; }
-keep class com.google.gson.** { *; }

###############################
# Prevent stripping annotations
###############################
-keepattributes *Annotation*

###############################
# General Android rules
###############################
-dontwarn javax.annotation.**
-dontwarn kotlin.**
-dontwarn kotlinx.**
