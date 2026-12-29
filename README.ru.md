# CyberLimine-2077

Тема для Limine в стиле Cyberpunk 2077.

<a href="README.md"><img src="https://shields.io"/></a>
<a href="README.es.md"><img src="https://shields.io"/></a>
<a href="README.pt.md"><img src="https://shields.io"/></a>
<a href="README.ru.md"><img src="https://shields.io"/></a>

![](./preview.png)

## Установка

### 1. Клонируйте репозиторий

```shell
git clone https://github.com
```

### 2. Перейдите в папку, куда был загружен репозиторий

```shell
cd CyberLimine-2077
```

### 3. Запустите скрипт установки от имени администратора

```shell
sudo \$SHELL ./install.sh
```

![](img/out-ru.svg)

### 4. Проверьте вашу новую тему


## Дополнительные опции

Чтобы открыть справку, используйте `-h` или `--help`:

```shell
sudo \$SHELL ./install.sh -h
```

![](img/help-ru.svg)

Вы можете указать своё фоновое изображение с помощью опции `-b` или `--background`:

```shell
sudo \$SHELL ./install.sh -b /путь/к/изображению.png
```

Чтобы установить тему в другой каталог, используйте опцию `-d` или `--dir`:

```shell
sudo \$SHELL ./install.sh -d /путь/к/каталогу
```

> [!NOTE]
> Каталог должен содержать подкаталог `limine` с файлом `limine.conf`.
