# Keep this file minimal so R8 can shrink aggressively.
# Library-specific keep rules are provided by Flutter/plugins.

-keepattributes Signature
-keepattributes *Annotation*

# Known optional classes referenced by transitive dependencies.
-dontwarn com.google.android.play.core.**
-dontwarn com.google.android.play.**
-dontwarn io.grpc.**
-dontwarn com.squareup.okhttp.**

