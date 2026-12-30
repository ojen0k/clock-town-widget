// SPDX-FileCopyrightText: 2026 ojen0k
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami

QQC2.ScrollView {
    id: page

    clip: true

    padding: Kirigami.Units.largeSpacing * 2

    contentWidth: availableWidth
    contentHeight: soundForm.implicitHeight

    QQC2.ScrollBar.vertical.policy:
        QQC2.ScrollBar.AsNeeded

    QQC2.ScrollBar.horizontal.policy:
        QQC2.ScrollBar.AlwaysOff

    property alias cfg_soundEnabled: soundCheck.checked
    property string cfg_clockSoundFrequency: "disabled"
    property alias cfg_transitionBells: bellsCheck.checked
    property alias cfg_roosterSound: roosterCheck.checked
    property alias cfg_wolfSound: wolfCheck.checked
    property alias cfg_soundVolume: volumeSlider.value
    property alias cfg_clockSoundPath: clockFile.filePath
    property alias cfg_bellSoundPath: bellFile.filePath
    property alias cfg_roosterSoundPath: roosterFile.filePath
    property alias cfg_wolfSoundPath: wolfFile.filePath

    Kirigami.FormLayout {
        id: soundForm

        width: page.availableWidth

        // General sound settings
        QQC2.CheckBox {
            id: soundCheck

            text: i18n("Enable sounds")
            checked: true
        }

        // Clock sounds
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Clock sounds")
        }

        QQC2.ComboBox {
            id: frequencySelector

            Kirigami.FormData.label: i18n("Play clock sound:")

            enabled: soundCheck.checked

            textRole: "text"
            valueRole: "value"

            model: [
                { text: i18n("Disabled"), value: "disabled" },
                { text: i18n("Every hour"), value: "hourly" },
                { text: i18n("Every minute"), value: "minute" }
            ]

            currentIndex: {
                const index = indexOfValue(
                    page.cfg_clockSoundFrequency
                )

                return index >= 0 ? index : 0
            }

            onActivated: {
                page.cfg_clockSoundFrequency = currentValue
            }
        }

        // Transition sounds
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Day and night transitions")
        }

        QQC2.CheckBox {
            id: bellsCheck

            text: i18n("Play warning bells")
            checked: false
            enabled: soundCheck.checked
        }

        QQC2.Label {
            text: i18n("Three bells, starting 30 seconds before each transition.")

            wrapMode: Text.WordWrap
            Layout.maximumWidth: 300
            enabled: soundCheck.checked
        }

        QQC2.CheckBox {
            id: roosterCheck

            text: i18n("Play rooster sound at dawn")
            checked: false
            enabled: soundCheck.checked
        }

        QQC2.CheckBox {
            id: wolfCheck

            text: i18n("Play wolf sound at nightfall")
            checked: false
            enabled: soundCheck.checked
        }

        // Volume
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Audio settings")
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Volume:")

            enabled: soundCheck.checked

            QQC2.Slider {
                id: volumeSlider

                from: 0
                to: 100
                stepSize: 5
                value: 50

                Layout.preferredWidth: 220
            }

            QQC2.Label {
                text: Math.round(volumeSlider.value) + "%"
                Layout.minimumWidth: 65
            }
        }

        // Audio files
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Audio files")
        }

        SoundFileSelector {
            id: clockFile

            Kirigami.FormData.label: i18n("Clock sound:")
            volume: volumeSlider.value / 100
        }

        SoundFileSelector {
            id: bellFile

            Kirigami.FormData.label: i18n("Warning bells:")
            volume: volumeSlider.value / 100
        }

        SoundFileSelector {
            id: roosterFile

            Kirigami.FormData.label: i18n("Dawn sound:")
            volume: volumeSlider.value / 100
        }

        SoundFileSelector {
            id: wolfFile

            Kirigami.FormData.label: i18n("Nightfall sound:")
            volume: volumeSlider.value / 100
        }

        QQC2.Label {
            text: i18n("Select your own WAV sound files.")
            wrapMode: Text.WordWrap
            Layout.maximumWidth: 350
        }

        Kirigami.InlineMessage {
            Layout.fillWidth: true
            Layout.maximumWidth: 400

            visible: true
            type: Kirigami.MessageType.Information

            text: i18n("Original game sound effects are not included or distributed with this widget due to copyright restrictions. Users can select their own legally obtained audio files.")
        }
    }
}
