// SPDX-FileCopyrightText: 2026 ojen0k
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import QtQuick.Dialogs
import org.kde.kirigami as Kirigami

QQC2.ScrollView {
    id: page

    clip: true

    padding: Kirigami.Units.largeSpacing * 2

    contentWidth: availableWidth
    contentHeight: appearanceForm.implicitHeight

    QQC2.ScrollBar.vertical.policy:
        QQC2.ScrollBar.AsNeeded

    QQC2.ScrollBar.horizontal.policy:
        QQC2.ScrollBar.AlwaysOff

    // Clock configuration
    property string cfg_clockStyle: "classic"
    property alias cfg_clockOpacity: opacitySlider.value

    // Digital clock configuration
    property alias cfg_digitalClockSize: digitalSizeSlider.value
    property string cfg_digitalClockPosition: "bottom"
    property string cfg_digitalClockColor: "#ffffff"
    property alias cfg_digitalClockBackground: backgroundCheck.checked
    property alias cfg_digitalClockBackgroundOpacity: backgroundOpacitySlider.value

    // Color picker
    ColorDialog {
        id: colorDialog

        title: i18n("Select text color")

        onAccepted: {
            page.cfg_digitalClockColor =
                selectedColor.toString()
        }
    }

    Kirigami.FormLayout {
        id: appearanceForm

        width: page.availableWidth

        // Main clock
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Clock appearance")
        }

        QQC2.ComboBox {
            id: styleSelector

            Kirigami.FormData.label: i18n("Clock style:")

            textRole: "text"
            valueRole: "value"

            model: [
                // Standard collection
                { text: i18n("Classic"), value: "classic" },
                { text: i18n("Dark"), value: "dark" },
                { text: i18n("Golden"), value: "golden" },
                { text: i18n("Monochrome"), value: "monochrome" },

                // Termina collection
                { text: i18n("Clock Town"), value: "clock_town" },
                { text: i18n("Woodfall"), value: "woodfall" },
                { text: i18n("Great Bay"), value: "great_bay" },
                { text: i18n("Snowhead (Winter)"), value: "snowhead_winter" },
                { text: i18n("Snowhead (Spring)"), value: "snowhead_spring" },
                { text: i18n("Ikana Canyon"), value: "ikana_canyon" },
                { text: i18n("The Moon"), value: "the_moon" },
                { text: i18n("Majora's Mask"), value: "majora_mask" }
            ]

            currentIndex: {
                switch (page.cfg_clockStyle) {
                    case "classic": return 0
                    case "dark": return 1
                    case "golden": return 2
                    case "monochrome": return 3
                    case "clock_town": return 4
                    case "woodfall": return 5
                    case "great_bay": return 6
                    case "snowhead_winter": return 7
                    case "snowhead_spring": return 8
                    case "ikana_canyon": return 9
                    case "the_moon": return 10
                    case "majora_mask": return 11
                    default: return 0
                }
            }

            onActivated: {
                page.cfg_clockStyle = currentValue
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Opacity:")

            QQC2.Slider {
                id: opacitySlider

                from: 20
                to: 100
                stepSize: 5
                value: 100

                Layout.preferredWidth: 220
            }

            QQC2.Label {
                text: Math.round(opacitySlider.value) + "%"
                Layout.minimumWidth: 65
            }
        }

        // Digital clock
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Digital clock appearance")
        }

        QQC2.ComboBox {
            id: positionSelector

            Kirigami.FormData.label: i18n("Position:")

            textRole: "text"
            valueRole: "value"

            model: [
                { text: i18n("Top"), value: "top" },
                { text: i18n("Center"), value: "center" },
                { text: i18n("Bottom"), value: "bottom" }
            ]

            currentIndex: {
                switch (page.cfg_digitalClockPosition) {
                    case "top": return 0
                    case "center": return 1
                    default: return 2
                }
            }

            onActivated: {
                page.cfg_digitalClockPosition = currentValue
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Text size:")

            QQC2.Slider {
                id: digitalSizeSlider

                from: 50
                to: 150
                stepSize: 5
                value: 100

                Layout.preferredWidth: 220
            }

            QQC2.Label {
                text: Math.round(digitalSizeSlider.value) + "%"
                Layout.minimumWidth: 65
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Text color:")

            Rectangle {
                width: 32
                height: 32
                radius: 4

                color: page.cfg_digitalClockColor

                border.width: 1
                border.color: Kirigami.Theme.textColor
            }

            QQC2.Button {
                text: i18n("Select color")

                onClicked: {
                    colorDialog.selectedColor =
                        page.cfg_digitalClockColor

                    colorDialog.open()
                }
            }
        }

        QQC2.CheckBox {
            id: backgroundCheck

            text: i18n("Show background")
            checked: true
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Background opacity:")

            enabled: backgroundCheck.checked

            QQC2.Slider {
                id: backgroundOpacitySlider

                from: 0
                to: 100
                stepSize: 5
                value: 80

                Layout.preferredWidth: 220
            }

            QQC2.Label {
                text: Math.round(backgroundOpacitySlider.value) + "%"
                Layout.minimumWidth: 65
            }
        }

        QQC2.Label {
            text: i18n("The digital clock can be enabled in General.")

            wrapMode: Text.WordWrap
            Layout.maximumWidth: 350
        }
    }
}