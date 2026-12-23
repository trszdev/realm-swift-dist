# ios-realm

SPM-пакет с готовым `Realm.xcframework` из [релиза realm-swift](https://github.com/realm/realm-swift/releases).
Продукт `Realm` — Obj-C API Realm с realm-core внутри, без Swift-модуля (`import Realm`, `#import <Realm/Realm.h>`).

Зачем отдельный пакет: пакет `realm-swift` собирает Realm и realm-core из исходников, а Scipio их собрать не может.
Таргеты realm-core ссылаются на символы друг друга, не объявляя зависимостей (например, `s2geometry` вызывает логгер
из `RealmCore`), и как отдельные динамические фреймворки не линкуются. Здесь только `binaryTarget`, его Scipio
не пересобирает, а копирует как есть.

Готовый xcframework — Obj-C без Swift-модуля, поэтому от версии Xcode он не зависит.
RealmSwift сюда не входит: его готовые сборки привязаны к версии Xcode.

## Обновление

1. Поменять версию в `url` в `Package.swift`.
2. Поменять `checksum`: digest ассета `Realm.spm.zip` на странице релиза
   или `swift package compute-checksum Realm.spm.zip` по скачанному архиву.
3. Закоммитить и поставить тег с версией Realm (`git tag 20.0.6`).
