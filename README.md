# CyberLimine-2077

Limine Theme inspired by Cyberpunk 2077.

<a href="README.md"><img src="https://img.shields.io/badge/ENGLISH-42e0e6?style=for-the-badge"/></a>
<a href="README.es.md"><img src="https://img.shields.io/badge/ESPAÑOL-42e0e6?style=for-the-badge"/></a>
<a href="README.pt.md"><img src="https://img.shields.io/badge/PORTUGUÊS-42e0e6?style=for-the-badge"/></a>
<a href="README.ru.md"><img src="https://img.shields.io/badge/РУССКИЙ-42e0e6?style=for-the-badge"/></a>

![](./preview.png)

## Installation

### 1. Clone the repo

```shell
git clone https://github.com/adnksharp/CyberLimine-2077
```

### 2. Go into the folder where the repository was downloaded

```shell
cd CyberLimine-2077
```

### 3. Run the installation script as admin

```shell
sudo $SHELL ./install.sh
```

![](img/out.svg)

### 4. Test your new theme


## Extra options

To see the help message, use `-h` or `--help`:

```shell
sudo $SHELL ./install.sh -h
```

![](img/help.svg)

You can define a specific background image with the `-b` or `--background` option:

```shell
sudo $SHELL ./install.sh -b /path/to/image.png
```

For install the theme in other directory, use the `-d` or `--dir` option:

```shell
sudo $SHELL ./install.sh -d /path/to/directory
```

> [!NOTE]
> Thetory must contain a `limine` subdirectory with the `limine.conf` file.
