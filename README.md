<p align="center">
  <img width="128" src="./docs/logo/logo.png" alt="ТУЕС" />
</p>

# Операционни системи — ТУЕС, 2026–2027, 11Б клас

Материали и практически упражнения за курса по операционни системи.

## Теория

- [Структура на курса](./theory/00-course-structure/).
- Преговор: представяне на данни и хардуер:
  [презентация](./theory/01-review-data-representation-and-hardware/01-review-data-representation-and-hardware__presentation.pdf)
  и [вариант с поетапно разкриване](./theory/01-review-data-representation-and-hardware/01-review-data-representation-and-hardware__presentation-segmented.pdf).

## Подготовка за контролното

Тук са събрани и материалите от 11А, за да можете да ги използвате за подготовка:

- Теоретичният преговор по-горе: представяне на данни и хардуер.
- [Въведение в асемблер](./practice/01-asm-introduction/): регистри,
  системни извиквания, условни преходи, цикли и подпрограми.
- [Работа с файлове](./practice/02-file-descriptors/): стандартни потоци,
  `open`, `read`, `write`, `close`, обработка на грешки, собствен `cat`,
  макроси и тернарен оператор.

Всяко практическо упражнение съдържа обяснения, кода от часовете и Makefile.
Примерите са за Linux x86-64. За асемблера са нужни NASM и GNU binutils;
за C - GCC и make. На Windows използвайте WSL с Ubuntu, а на macOS -
Linux x86-64 среда. Контейнерите за упражненията на 11Б по-долу са отделни
среди и не изграждат автоматично новите папки от 11А.

`06-lseek.c` е започнат пример от 11А и все още не използва `lseek`.
Запазен е в оригиналния си вид; не е завършено решение.

Източник: [материалите на 11А](https://github.com/os-tues/os-tues-2026-2027-11a/tree/6d5d023deb1e4b15f7e93c6a5a8f03a35742a45a),
състояние към 3 декември 2026 г. Презентациите са на Ангел Пенчев.

## Практика

Упражнения от часовете на 11Б:

- [01. Boot сектор — 512 байта](./practice/01-bootloader/): NASM и QEMU в Docker.
- [02. Hello World с NASM](./practice/02-hello-world/): Linux системни извиквания.
- [03. Отпечатване на число от регистър](./practice/03-print-number/): стартов код и работа с Makefile през Linux, Docker или WSL.

## Бърз старт

Необходим е работещ Docker с Docker Compose.
На Windows използвайте Docker Desktop с Linux containers.

```sh
cd practice/01-bootloader
docker compose build
docker compose run --rm lab
```

Build се прави еднократно. В контейнера:

```sh
boot
```

Редактирайте [`practice/01-bootloader/asm/boot.asm`](./practice/01-bootloader/asm/boot.asm)
във VS Code на своя компютър. Папката е свързана с контейнера.
Изход от QEMU: **Alt+2 → `quit` → Enter**. После отново `boot` в същия контейнер.

## Работа във VS Code

Отворете цялата папка на репото. От **Terminal → Run Task**:

1. **Bootloader: build image** — еднократна подготовка.
2. **Bootloader: open lab** — отваря контейнера в терминала; въведете `boot`.

## Организация

- `theory/` — теоретични материали.
- `practice/` — номерирани практически упражнения, всяко със собствен README.
- `docs/` — общи изображения и ресурси.
- `.vscode/` — задачи за стартиране на практическата среда.
- `.githooks/`, `scripts/`, `.github/workflows/` — проверки за commit съобщенията.

За включване на локалната проверка за Conventional Commits:

Hook-ът изисква Bash 4 или по-нов. На macOS: `brew install bash`.

```sh
sh scripts/setup-hooks.sh
```

Например: `feat: add bootloader exercise` или `docs: add course notes`.
На Windows изпълнете командата през Git Bash или WSL.

Хранилище: [os-tues/os-tues-2026-2027-11b](https://github.com/os-tues/os-tues-2026-2027-11b).
