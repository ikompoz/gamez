# Added to the release build by the Flutter Gradle plugin, which looks for this file.
#
# The ad SDK brings in WorkManager 2.7 and Room 2.2, which create these classes
# by reflection. Their own rules keep the classes but not the constructors, and
# R8 then removes those: without the lines below the release app crashes at
# launch ("Failed to create an instance of androidx.work.impl.WorkDatabase").
# Debug builds are not shrunk, so only a release build shows it.
-keep class * extends androidx.room.RoomDatabase {
    <init>();
}
-keep class * extends androidx.work.InputMerger {
    <init>();
}
