# 또미루니 맥미니 실행 안내

이 프로젝트는 `eunmin003/ddomiruni` 저장소 양식을 유지한 Flutter 앱입니다. Android 네이티브 언어는 Kotlin이며, Android Studio에서 Android와 iOS 대상으로 실행할 수 있습니다.

## 프로젝트 구조

- `lib/main.dart`: 앱 시작점
- `lib/screen/`: 메인 화면, 캘린더, 친구목록 화면
- `lib/component/`: 픽셀 UI 컴포넌트
- `lib/model/`: 일정, 친구, 압박도 데이터 모델
- `android/app/build.gradle.kts`: Android Kotlin Gradle 설정
- `android/app/src/main/kotlin/.../MainActivity.kt`: Android Kotlin 엔트리 파일
- `ios/`: iOS 실행용 Flutter 프로젝트 파일

## 맥미니에서 처음 열 때

1. Flutter SDK를 설치합니다.
   - https://docs.flutter.dev/get-started/install/macos
2. Android Studio를 설치하고 Flutter, Dart 플러그인을 설치합니다.
3. iOS 실행도 필요하면 Xcode를 설치합니다.
4. Android Studio에서 이 프로젝트 폴더를 엽니다.
5. 터미널에서 아래 명령을 실행합니다.

```bash
flutter pub get
flutter doctor
```

압축 파일로 옮긴 뒤 Android Gradle 실행 권한 오류가 나오면 아래 명령을 한 번만 실행하세요.

```bash
chmod +x android/gradlew
```

## Android 실행

1. Android Studio에서 Android 에뮬레이터나 실제 기기를 선택합니다.
2. 아래 명령으로 실행하거나 Android Studio의 Run 버튼을 누릅니다.

```bash
flutter run
```

Android Studio가 Flutter SDK 경로를 물어보면 맥에 설치한 Flutter 폴더를 선택하세요.

## iOS 실행

맥미니에서만 iOS 시뮬레이터 실행이 가능합니다. Xcode 설치 후 아래 명령을 실행합니다.

```bash
flutter pub get
flutter run
```

의존성 문제가 나오면 다음 명령을 한 번 실행한 뒤 다시 실행하세요.

```bash
cd ios
pod install
cd ..
flutter run
```

## 주의할 파일

`android/local.properties` 파일은 각 컴퓨터의 Android SDK와 Flutter SDK 경로가 들어가는 로컬 설정 파일입니다. Windows 경로가 들어가면 맥에서 실행이 막힐 수 있으므로 배포용 압축 파일에는 포함하지 않았습니다. Android Studio나 `flutter pub get` 실행 과정에서 맥 환경에 맞게 다시 만들어집니다.

## 현재 구현된 화면

- 일정 추가 / 캘린더 / 친구목록 상단 탭
- 오늘의 압박도 5단계 표시
- 2026년 6월 캘린더 예시 일정
- 친구별 상태 표시
- iOS 홈 화면 위젯 느낌의 정보 카드 디자인
