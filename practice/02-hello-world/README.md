# 02. Hello World с NASM

Минимална Linux x86-64 програма. Контейнерът предоставя Linux средата
с NASM, ld и make. Makefile само компилира, линква и изпълнява асемблито.

От тази папка подгответе и отворете средата:

```sh
docker compose build
docker compose run --rm lab
```

Вътре в контейнера:

```sh
make run
```

Резултат: `Hello World`.

`make` само компилира, `make run` компилира при промени и изпълнява,
а `make clean` изтрива компилираните файлове от `/tmp`.
След промяна на `hello.asm` изпълнете отново `make run`.

`1` е Linux `write`, а `60` е Linux `exit`.
`10` в края на текста е нов ред. С `exit` напускате контейнера.
