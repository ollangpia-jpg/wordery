#!/usr/bin/env bash
# 말하기 연습(음성 인식)에 필요한 권한을 안드로이드 설정에 넣어요.
set -e
M=android/app/src/main/AndroidManifest.xml
if ! grep -q "android.permission.RECORD_AUDIO" "$M"; then
  sed -i 's#</manifest>#    <uses-permission android:name="android.permission.RECORD_AUDIO" />\n</manifest>#' "$M"
fi
if ! grep -q "android.speech.RecognitionService" "$M"; then
  sed -i 's#</manifest>#    <queries>\n        <intent>\n            <action android:name="android.speech.RecognitionService" />\n        </intent>\n    </queries>\n</manifest>#' "$M"
fi
echo "manifest patched"
