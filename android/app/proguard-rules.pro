# Prevent ARCore Sceneform classes from being stripped
-keep class com.google.ar.** { *; }
-dontwarn com.google.ar.**

# Prevent Sceneform animation and rendering classes from being removed
-keep class com.google.ar.sceneform.** { *; }
-dontwarn com.google.ar.sceneform.**

# Keep inner classes related to rendering and assets
-keep class com.google.ar.sceneform.assets.** { *; }
-dontwarn com.google.ar.sceneform.assets.**
