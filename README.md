# Clock Town Widget

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![KDE Plasma](https://img.shields.io/badge/KDE%20Plasma-6-1D99F3)
![License](https://img.shields.io/badge/license-GPL--3.0--or--later-green)
![Platform](https://img.shields.io/badge/platform-Linux-orange)
![Downloads](https://img.shields.io/github/downloads/ojen0k/clock-town-widget/total)
[![KDE Store](https://img.shields.io/badge/KDE%20Store-Download-1D99F3?logo=kde&logoColor=white)](https://store.kde.org/p/2385763/)

A customizable desktop clock widget for KDE Plasma 6, inspired by the iconic Clock Tower from *The Legend of Zelda: Majora's Mask*.

Bring a little piece of Termina to your Linux desktop with customizable visual styles, independent clock movements, a configurable day and night cycle, and support for custom sound effects.

Built with QML, Qt Quick, KDE Plasma, and custom SVG artwork.

![Clock Town Widget Preview](screenshots/preview.png)

## Features

- Twelve visual styles inspired by different locations and themes.
- Scalable SVG artwork.
- Adjustable widget size and opacity.
- Independent minute ring and hour dial movement settings.
- Three movement modes: Instant, Mechanical, and Smooth.
- Configurable mechanical animation duration.
- Customizable day and night cycle.
- Optional digital clock with 12-hour and 24-hour formats.
- Custom digital clock size, position, text color, and background opacity.
- Optional time and date tooltip.
- Custom hourly and minute sound effects.
- Warning bells before day and night transitions.
- Optional rooster and wolf sound effects.
- Adjustable sound volume.
- Persistent configuration.

## Clock Styles

Choose from twelve included visual styles:

| Style | Inspiration |
|---|---|
| Classic | Original Clock Tower appearance |
| Dark | Dark and muted colors |
| Golden | Warm golden tones |
| Monochrome | Grayscale palette |
| Clock Town | The central town of Termina |
| Woodfall | Forest and swamp environments |
| Great Bay | Ocean and coastal environments |
| Snowhead Winter | Frozen mountain landscapes |
| Snowhead Spring | Snowhead after the winter |
| Ikana Canyon | Ancient ruins and desert landscapes |
| The Moon | The mysterious atmosphere of the Moon |
| Majora's Mask | Colors inspired by Majora's Mask |

![Available clock styles](screenshots/styles.png)

## Requirements

- Linux
- KDE Plasma 6
- Qt 6 and Qt Quick
- KDE Frameworks 6
- Qt Multimedia for audio playback

Python 3 is only required for developers who want to regenerate the visual styles. It is not required to use the widget.

## Installation


### Install from KDE Store (Recommended)

1. Right-click your desktop and enter Edit Mode.
2. Open **Add Widgets**.
3. Select **Get New Widgets → Download New Plasma Widgets**.
4. Search for **Clock Town Widget**.
5. Click **Install**.
6. Add the widget to your desktop.

Alternatively, visit the
[Clock Town Widget KDE Store page](https://store.kde.org/p/2385763/).


### Install from GitHub Releases

1. Download the latest `.plasmoid` file from the
   [Releases page](https://github.com/ojen0k/clock-town-widget/releases/latest).
2. Enter desktop edit mode in KDE Plasma.
3. Open **Add Widgets**.
4. Select **Get New Widgets → Install Widget From Local File**.
5. Select the downloaded `.plasmoid` file.
6. Add Clock Town Widget to your desktop.


### Manual installation

Clone the repository:

```bash
git clone https://github.com/ojen0k/clock-town-widget.git
cd clock-town-widget
```

Install the widget:

```bash
kpackagetool6 -t Plasma/Applet -i ./plasmoid
```

Enter desktop edit mode, open the widget browser, search for **Clock Town Widget**, and add it to your desktop.

### Updating

Pull the latest changes:

```bash
git pull
```

Update the installed widget:

```bash
kpackagetool6 -t Plasma/Applet -u ./plasmoid
```

If the changes are not immediately visible, restart your Plasma session.

### Uninstalling

Remove the widget from your desktop and run:

```bash
kpackagetool6 -t Plasma/Applet -r com.github.ojen0k.clocktownwidget
```

## Configuration

Right-click the widget and select its configuration option.

### Appearance

Customize the visual style and opacity of the clock.

The optional digital clock also supports independent customization of its size, position, text color, background visibility, and background opacity.

![Appearance settings](screenshots/appearance.png)

### Animation

The minute ring and hour dial can use independent movement modes.

| Mode | Description |
|---|---|
| Instant | Updates the rotation immediately without animation. |
| Mechanical | Moves through discrete steps using an animated transition. |
| Smooth | Continuously interpolates rotation for fluid movement. |

The duration of mechanical animations can also be adjusted.

Mechanical is the default movement mode, offering a balance between visual appearance and resource usage.

![Animation settings](screenshots/animation.png)

### General

Configure the tooltip, digital clock visibility, time format, seconds display, and day and night transition times.

The default transition times are:

- Day begins at 06:00.
- Night begins at 18:00.

The clock follows the local system time.

![General settings](screenshots/general.png)

### Sound

Customize the audio experience with your own WAV files.

Available sound events include:

- Clock movement every minute or every hour.
- Warning bells 30, 20, and 10 seconds before a day or night transition.
- Rooster sound when the day begins.
- Wolf sound when the night begins.

Each sound file can be selected and previewed directly from the configuration menu.

Audio playback is optional and can be disabled at any time.

![Sound settings](screenshots/sound.png)

## Custom Sounds

Original sound effects from *The Legend of Zelda: Majora's Mask* are not included or distributed with this project.

To configure your own sounds:

1. Open the widget configuration.
2. Navigate to the Sound category.
3. Select your own legally obtained WAV files.
4. Preview the selected audio files.
5. Enable the desired sound events.
6. Adjust the volume and apply your settings.

The widget uses local audio files and does not download sound effects from the Internet.

## Development

The widget is implemented using QML, Qt Quick, KDE Plasma APIs, and layered SVG artwork.

### Project structure

```text
clock-town-widget/
├── plasmoid/
│   ├── metadata.json
│   └── contents/
│       ├── config/
│       │   ├── config.qml
│       │   └── main.xml
│       ├── img/
│       │   └── ...
│       ├── ui/
│       │   ├── main.qml
│       │   ├── configAppearance.qml
│       │   ├── configAnimation.qml
│       │   ├── configGeneral.qml
│       │   ├── configSound.qml
│       │   ├── SoundController.qml
│       │   └── SoundFileSelector.qml
│       └── icon.png
├── scripts/
│   └── generate_styles.py
├── screenshots/
├── .gitignore
├── LICENSE
└── README.md
```

### Generating visual styles

The Classic style serves as the base artwork for the other color palettes.

To regenerate the alternative styles, run:

```bash
python3 scripts/generate_styles.py
```

All generated visual styles are already included in the widget package.

### Testing

During development, the widget can be launched independently using:

```bash
plasmoidviewer -a ./plasmoid
```

The `plasmoidviewer` utility is provided by the Plasma development tools.

## Known Limitations

- Smooth movement may consume more system resources than Instant or Mechanical movement.
- Audio configuration is independent for each widget instance. Multiple instances with audio enabled may play sounds simultaneously.
- Custom sound files must remain accessible at their configured locations.
- If day and night transition times are identical, the visual clock falls back to the default cycle and transition sounds are disabled.
- Some audio devices may introduce playback delays after periods of inactivity.

## License

The original source code of this project is licensed under the GNU General Public License v3.0 or later (GPL-3.0-or-later).

See the [LICENSE](LICENSE) file for the complete license text.

Copyright © 2026 ojen0k.

The source code license does not grant rights to third-party intellectual property.

## Disclaimer

Clock Town Widget is an unofficial, non-commercial, fan-made project.

It is not affiliated with, endorsed by, sponsored by, or associated with Nintendo.

*The Legend of Zelda*, *Majora's Mask*, and related names, designs, and intellectual property belong to their respective rights holders.

No original game sound effects are distributed with this project.

## Credits

- **Development and SVG recreation:** [ojen0k](https://github.com/ojen0k)
- **Original inspiration:** The Clock Tower from *The Legend of Zelda: Majora's Mask*, by Nintendo.
- **Technologies:** KDE Plasma, Qt, QML, Inkscape, and Python.

## Contributing

Suggestions, bug reports, and contributions are welcome through GitHub Issues and Pull Requests.

If you enjoy the widget, consider giving the repository a star.

---

Made with love for KDE Plasma and Majora's Mask.