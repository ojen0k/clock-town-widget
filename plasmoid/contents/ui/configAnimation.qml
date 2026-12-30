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
    contentHeight: animationForm.implicitHeight

    QQC2.ScrollBar.vertical.policy:
        QQC2.ScrollBar.AsNeeded

    QQC2.ScrollBar.horizontal.policy:
        QQC2.ScrollBar.AlwaysOff

    // Configuration properties
    property string cfg_movementMode: "mechanical"
    property string cfg_hourMovementMode: "mechanical"
    property alias cfg_animationDuration: durationSlider.value

    // Available movement modes
    readonly property var movementOptions: [
        { text: i18n("Instant"), value: "instant" },
        { text: i18n("Mechanical"), value: "mechanical" },
        { text: i18n("Smooth"), value: "smooth" }
    ]

    Kirigami.FormLayout {
        id: animationForm

        width: page.availableWidth

        // Movement settings
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Movement settings")
        }

        // Minute ring
        QQC2.ComboBox {
            id: minuteSelector

            Kirigami.FormData.label:
                i18n("Minute ring movement:")

            textRole: "text"
            valueRole: "value"

            model: page.movementOptions

            currentIndex: {
                switch (page.cfg_movementMode) {
                    case "instant": return 0
                    case "smooth": return 2
                    default: return 1
                }
            }

            onActivated: {
                page.cfg_movementMode = currentValue
            }
        }

        // Hour dial
        QQC2.ComboBox {
            id: hourSelector

            Kirigami.FormData.label:
                i18n("Hour dial movement:")

            textRole: "text"
            valueRole: "value"

            model: page.movementOptions

            currentIndex: {
                switch (page.cfg_hourMovementMode) {
                    case "instant": return 0
                    case "smooth": return 2
                    default: return 1
                }
            }

            onActivated: {
                page.cfg_hourMovementMode = currentValue
            }
        }

        // Mechanical animation
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label:
                i18n("Mechanical animation")
        }

        RowLayout {
            Kirigami.FormData.label:
                i18n("Animation duration:")

            enabled:
                page.cfg_movementMode === "mechanical"
                || page.cfg_hourMovementMode === "mechanical"

            QQC2.Slider {
                id: durationSlider

                from: 100
                to: 1500
                stepSize: 100
                value: 500

                Layout.preferredWidth: 220
            }

            QQC2.Label {
                text: Math.round(durationSlider.value) + " ms"

                Layout.minimumWidth: 65
            }
        }

        QQC2.Label {
            text: i18n("Animation duration applies to mechanical movement only.")

            wrapMode: Text.WordWrap
            Layout.maximumWidth: 350
        }
    }
}