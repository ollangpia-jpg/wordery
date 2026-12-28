# Wordery (APK 만들기)

가족 영어·일본어 단어 학습 앱을 안드로이드 앱(APK)으로 만드는 프로젝트예요.

## 방법 1) GitHub에서 자동으로 만들기 (PC에 설치할 것 없음)
1. GitHub에 새 저장소를 만들고 이 폴더의 내용을 모두 올려요. (`git push` 권장. 웹에서 끌어다 놓기는 파일이 많아서 어려워요)
2. 저장소의 **Actions → Build APK → Run workflow** 를 눌러요. (main에 올리면 자동으로 시작돼요)
3. 5~10분 뒤 저장소의 **Releases** 에 `Wordery.apk` 가 생겨요. 폰에서 그 링크로 받아 설치해요.

## 방법 2) PC에서 직접 만들기
필요한 것: Node.js 20 이상, JDK 17, Android Studio(Android SDK 포함).
```
npm install
npx cap add android
npx capacitor-assets generate --android
bash scripts/patch-android.sh
npx cap sync android
cd android && ./gradlew assembleDebug      # 윈도우는 gradlew.bat assembleDebug
```
결과: `android/app/build/outputs/apk/debug/app-debug.apk`

## 설치할 때
- 폰에서 "출처를 알 수 없는 앱 설치"를 허용해야 해요.
- 앱의 기록은 브라우저 버전과 따로 저장돼요. 옮기려면 브라우저 버전의 기록 탭에서 백업한 뒤 앱의 기록 탭에서 복원해요.

## 앱을 고쳤을 때
`www/index.html` 을 새 파일로 바꿔서 올리면 APK가 다시 만들어져요.
