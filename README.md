# SnapSpeak

写真から英語表現を作り、聞く、話す、保存する流れを検証する Flutter PoC です。

## セットアップ

```bash
flutter pub get
cp .env.example .env
flutter run
```

`GEMINI_API_KEY` が空の場合は Mock モードで動作します。実 API を使う場合は `.env` に API キーを設定してください。

## 確認済み

```bash
flutter analyze
flutter test
flutter build web --debug
```
