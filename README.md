# Cocktail Advisor — iOS

Нативный iOS-клиент Cocktail Advisor. Текущий этап — технический скелет, без реализации пользовательских функций. Реализация iOS-функций начнётся отдельными этапами после веб-MVP.

## Стек
Swift 6 (компилятор Swift 6.4), Xcode 27.3, iOS 18+, SwiftUI, Observation, structured concurrency. SPM для будущих зависимостей. REST/OpenAPI и Keycloak — общий контракт, не подключены в скелете.

## Запуск
1. Установить Xcode 27.x с iOS Simulator.
2. Открыть `CocktailAdvisor.xcodeproj`, выбрать shared scheme `CocktailAdvisor` и iPhone simulator.
3. Run (⌘R), Test (⌘U). Для устройства потребуется собственная команда подписи; секреты в Git не добавлять.

CLI: `xcodebuild -project CocktailAdvisor.xcodeproj -scheme CocktailAdvisor -showdestinations`, затем `xcodebuild -project CocktailAdvisor.xcodeproj -scheme CocktailAdvisor -destination 'id=<SIMULATOR_UDID>' CODE_SIGNING_ALLOWED=NO test`.

Проект не обращается к сети, не содержит токенов, API-контрактов-заглушек и дизайн-макетов. Подробности: [локальные документы](docs/README.md), [правила агентов](AGENTS.md).
