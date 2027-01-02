#!/usr/bin/env bash
# The app that runs Main.kt: the converted SwiftUI app of ri354apps/ui with this folder's files and a screen of their own in it. Writes probe.apk.
set -eu
cp -r ri354apps/ui probe
main=probe/app/src/main
mkdir -p $main/java/com/demo $main/assets
cp ri354/HttpSupport.kt ri354/UiKitRequests.kt ri354/Main.kt $main/java/com/demo/
cp ri354/cases.txt ri354/chosen.txt $main/assets/
sed -i 's#</application>#<activity android:name="com.demo.screens.ProbeActivity" android:exported="true" /></application>#' $main/AndroidManifest.xml
cd probe && chmod +x gradlew && ./gradlew :app:assembleDebug -Dorg.gradle.jvmargs="-Xmx4g -Dfile.encoding=UTF-8" --no-daemon 2>&1 | tee build.log | grep -E "^e: |BUILD" | head -40
cp app/build/outputs/apk/debug/app-debug.apk ../probe.apk
