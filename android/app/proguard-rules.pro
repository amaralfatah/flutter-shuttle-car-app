# Add custom Proguard rules here if needed
# Keep annotations to avoid warnings
-keepattributes *Annotation*

# Keep all flutter related classes (custom Flutter rule)
-keep class io.flutter.** { *; }
