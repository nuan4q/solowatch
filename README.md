# SoloWatch — тестовое watchOS-only приложение

Одно приложение **только для Apple Watch**. iPhone-компаньона нет вообще: в архиве
ровно один бандл — `Payload/SoloWatch.app`, собранный под `watchOS`.

| Параметр | Значение |
|---|---|
| Bundle ID | `ru.thenck4.solowatch` |
| Платформа | watchOS (SDK `watchos`), устройство Apple Watch (`TARGETED_DEVICE_FAMILY = 4`) |
| Минимальная версия | watchOS 11.0 |
| Компаньон | отсутствует (`WKCompanionAppBundleIdentifier` в Info.plist не задан) |
| Флаги Info.plist | `WKApplication = true`, `WKWatchOnly = true` (⚠️ вместе с `WKWatchOnly` **нельзя** задавать `WKRunsIndependentlyOfCompanionApp` — установка падает с `IXUserPresentableErrorDomain`) |
| Подпись | выключена (`CODE_SIGNING_ALLOWED=NO`) — CI собирает неподписанный артефакт |

## Что внутри

- **Экран 1 «Диск»** — один взгляд: кольцо-уровень, значение крутится **цифровой коронкой**
  (`digitalCrownRotation` с детентами и тактильным щелчком), под ним одна кнопка **«Пульс»**
  (`sensoryFeedback(.success)` + Double Tap через `handGestureShortcut(.primaryAction)`).
  В Always-On кнопка скрывается, кольцо и число остаются.
- **Экран 2 «Инфо»** — четыре коротких строки: компаньон `нет`, режим `watch-only`,
  iPhone `не нужен`, версия watchOS. Навигация — вертикальный свайп (`TabView` + `.verticalPage`).

## Сборка

Проект генерируется XcodeGen из `project.yml` (`.xcodeproj` в репозиторий не коммитится).

```bash
xcodegen generate
xcodebuild build -project SoloWatch.xcodeproj -scheme SoloWatch \
  -configuration Release -destination 'generic/platform=watchOS' \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY=""
```

Готовый артефакт — `Payload/SoloWatch.app` → `solowatch-watchonly.ipa`.

CI: `.github/workflows/watch-ipa.yml` (workflow_dispatch) — собирает `.ipa` + `SoloWatch.app.zip`
и дополнительно снимает скриншот с watchOS-симулятора.

## Установка на часы

Неподписанный `.ipa` нельзя поставить на часы: у watchOS нет sideload-пути (AltStore/Sideloadly
работают только с iOS и не устанавливают watchOS-приложения). Реальные варианты:

1. **Xcode** на Mac: открыть проект, выбрать схему `SoloWatch`, Run на парных часах
   (бесплатный Apple ID даёт сборку на 7 дней, платный — на год).
2. **TestFlight / App Store Connect** с платным аккаунтом разработчика — для watch-only
   приложения загружается тот же архив.
3. Скриншот из симулятора (артефакт CI) — чтобы посмотреть интерфейс без устройства.
