# DOOM Eternal GRUB Theme

GRUB2 boot loader theme inspired by **id Software's DOOM Eternal**. 27 hand-picked wallpapers (the Slayer, Crucible, hellish citadels, Mars fortress, the Cultist Base) in three resolutions: **1366×768**, **1920×1080**, **2560×1440**.

The installer detects your screen, lets you pick a single wallpaper or set up a **random pool** that rotates every boot.

> Тема загрузчика GRUB2 в стилистике **DOOM Eternal** от id Software. 27 отобранных вручную обоев (Палач Рока, Крусибл, адские цитадели, крепость на Марсе, культистская база) в трёх разрешениях: **1366×768**, **1920×1080**, **2560×1440**.
>
> Установщик сам определяет разрешение экрана, даёт выбрать конкретные обои или собрать **рандом-пул**, в котором каждая загрузка показывает другую картинку.

---

## Quick install | Быстрый старт

```bash
git clone https://github.com/DmitryBykov-ISPO/doom-eternal-grub.git
cd doom-eternal-grub
sudo ./install.sh
```

You'll be asked to pick install mode:

```
>>> Pick install mode:
  1) Single wallpaper       (one fixed background)
  2) Random one-time pick   (rolls now, then fixed)
  3) Random pool            (different wallpaper every boot)
```

For **mode 3** the installer asks which wallpapers go into the pool — `all`, individual numbers (`3,5,7`), or ranges (`1-10,15,20-27`). A small systemd service is then enabled that rotates `background.jpg` once per boot.

Reboot to see your new GRUB.

> Установщик предложит выбрать режим установки:
>
> - **1) Single wallpaper** — один фиксированный фон.
> - **2) Random one-time pick** — выбирает случайный фон сейчас и закрепляет его.
> - **3) Random pool** — каждая загрузка показывает случайный фон из пула.
>
> В режиме **3** установщик спросит, какие обои добавить в пул: можно ввести `all` (все), конкретные номера (`3,5,7`) или диапазоны (`1-10,15,20-27`). Затем включается небольшой systemd-сервис, который раз в загрузку обновляет файл `background.jpg`.
>
> После установки перезагрузись — увидишь новый GRUB.

---

## Gallery | Галерея

Click any thumbnail to view the 1920×1080 version. Names below match what `install.sh` shows.

> Кликни на превью, чтобы посмотреть в разрешении 1920×1080. Имена под картинками — те же, что показывает `install.sh`.

<table>
<tr>
<td align="center"><a href="doometernal/backgrounds/doom-logo_1920x1080.jpg"><img src="preview/doom-logo.jpg" width="240"></a><br><sub><code>doom-logo</code><br>The classic DOOM logo, white on black</sub></td>
<td align="center"><a href="doometernal/backgrounds/slayer-fortress_1920x1080.jpg"><img src="preview/slayer-fortress.jpg" width="240"></a><br><sub><code>slayer-fortress</code><br>Slayer in the Fortress of Doom</sub></td>
<td align="center"><a href="doometernal/backgrounds/slayer-vega_1920x1080.jpg"><img src="preview/slayer-vega.jpg" width="240"></a><br><sub><code>slayer-vega</code><br>Slayer with VEGA core, hellfire backdrop</sub></td>
<td align="center"><a href="doometernal/backgrounds/hell-cathedral_1920x1080.jpg"><img src="preview/hell-cathedral.jpg" width="240"></a><br><sub><code>hell-cathedral</code><br>Hellish cathedral interior, demon arch</sub></td>
</tr>
<tr>
<td align="center"><a href="doometernal/backgrounds/139glg_1920x1080.jpg"><img src="preview/139glg.jpg" width="240"></a><br><sub><code>139glg</code><br>Ornate hell door with rune emblems</sub></td>
<td align="center"><a href="doometernal/backgrounds/3ld3z6_1920x1080.jpg"><img src="preview/3ld3z6.jpg" width="240"></a><br><sub><code>3ld3z6</code><br>Demon battlefield, ash & embers</sub></td>
<td align="center"><a href="doometernal/backgrounds/6q1d97_1920x1080.jpg"><img src="preview/6q1d97.jpg" width="240"></a><br><sub><code>6q1d97</code><br>Mars fortress hangar, red sky</sub></td>
<td align="center"><a href="doometernal/backgrounds/dgedqg_1920x1080.jpg"><img src="preview/dgedqg.jpg" width="240"></a><br><sub><code>dgedqg</code><br>Slayer striding into demon legion</sub></td>
</tr>
<tr>
<td align="center"><a href="doometernal/backgrounds/exje8k_1920x1080.jpg"><img src="preview/exje8k.jpg" width="240"></a><br><sub><code>exje8k</code><br>Cultist base entrance, ice and red</sub></td>
<td align="center"><a href="doometernal/backgrounds/j5pxzw_1920x1080.jpg"><img src="preview/j5pxzw.jpg" width="240"></a><br><sub><code>j5pxzw</code><br>Marauder lurking in mist</sub></td>
<td align="center"><a href="doometernal/backgrounds/k78g87_1920x1080.jpg"><img src="preview/k78g87.jpg" width="240"></a><br><sub><code>k78g87</code><br>Doom Hunter glow over hell rocks</sub></td>
<td align="center"><a href="doometernal/backgrounds/zxy9rj_1920x1080.jpg"><img src="preview/zxy9rj.jpg" width="240"></a><br><sub><code>zxy9rj</code><br>Argent tower silhouette, ember sky</sub></td>
</tr>
</table>

There are **27** wallpapers total — the rest are previewable in the `preview/` folder.

> Всего в теме **27** обоев. Остальные превью лежат в папке `preview/`.

---

## Re-pick wallpaper or change mode | Сменить обои или режим

Just re-run the installer — it overwrites everything cleanly and reapplies your new choice:

```bash
sudo ./install.sh
```

> Просто запусти установщик ещё раз — он чисто переустановит тему и применит новый выбор.

---

## Uninstall | Удаление

```bash
sudo ./uninstall.sh
```

This restores `/etc/default/grub` from the backup, removes `/boot/grub/themes/doometernal`, disables and removes the rotator service, and regenerates `grub.cfg`.

> Восстанавливает `/etc/default/grub` из автоматического бэкапа, удаляет `/boot/grub/themes/doometernal`, отключает и убирает systemd-сервис ротации, перегенерирует `grub.cfg`.

---

## Customizing | Тонкая настройка

Edit `/boot/grub/themes/doometernal/theme.txt` (font sizes, colors, menu layout) and then regenerate the GRUB config:

```bash
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

> Поправь `/boot/grub/themes/doometernal/theme.txt` (размер шрифта, цвета, расположение меню) и перегенерируй конфиг GRUB командой выше.

---

## Theme palette | Палитра темы

| Hex       | Use                                  | Назначение                                  |
|-----------|--------------------------------------|---------------------------------------------|
| `#C00000` | Blood red, title and progress fill   | Кровавый красный, заголовок и прогресс-бар  |
| `#FF6B00` | Hellfire orange, selected item text  | Адский оранжевый, выделенный пункт меню     |
| `#1A0F0A` | Charred background fallback          | Запасной обугленный чёрный фон              |
| `#F5C998` | Warm highlight, accent text          | Тёплая подсветка, акцентный текст           |
| `#D8C8B0` | Bone for unselected text             | Костяной для невыделенных строк             |

---

## Credits & License | Авторы и лицензия

Wallpapers depict characters and locations from **DOOM Eternal** and the wider **DOOM** franchise by **[id Software](https://www.idsoftware.com/)** (published by Bethesda Softworks / ZeniMax Media). All such artwork remains the property of id Software / Bethesda. This is a non-commercial fan project for personal desktop use.

Code (scripts, theme.txt, icons) — MIT, see [LICENSE](LICENSE).

> Обои изображают персонажей и локации **DOOM Eternal** и франшизы **DOOM** разработчика **[id Software](https://www.idsoftware.com/)** (издатель Bethesda Softworks / ZeniMax Media). Права на арт принадлежат id Software / Bethesda. Это некоммерческий фанатский проект для личного использования на десктопе.
>
> Код (скрипты, `theme.txt`, иконки) распространяется под лицензией **MIT**, см. файл [LICENSE](LICENSE).
