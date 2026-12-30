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
    contentHeight: generalForm.implicitHeight

    QQC2.ScrollBar.vertical.policy:
        QQC2.ScrollBar.AsNeeded

    QQC2.ScrollBar.horizontal.policy:
        QQC2.ScrollBar.AlwaysOff

    property alias cfg_showTooltip: tooltipCheck.checked
    property alias cfg_showDigitalClock: digitalCheck.checked
    property alias cfg_showSeconds: secondsCheck.checked

    property string cfg_timeFormat: "24h"
    property int cfg_dayStart: 360
    property int cfg_nightStart: 1080

    Kirigami.FormLayout {
        id: generalForm

        width: page.availableWidth

        // Display settings
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Display")
        }

        QQC2.CheckBox {
            id: tooltipCheck
            text: i18n("Show tooltip")
            checked: true
        }

        QQC2.CheckBox {
            id: digitalCheck
            text: i18n("Show digital clock")
            checked: false
        }

        QQC2.ComboBox {
            id: formatSelector

            Kirigami.FormData.label: i18n("Time format:")

            textRole: "text"
            valueRole: "value"

            model: [
                { text: i18n("24 hours"), value: "24h" },
                { text: i18n("12 hours"), value: "12h" }
            ]

            currentIndex: page.cfg_timeFormat === "12h" ? 1 : 0

            onActivated: {
                page.cfg_timeFormat = currentValue
            }
        }

        QQC2.CheckBox {
            id: secondsCheck
            text: i18n("Show seconds")
            checked: true
        }

        // Day and night cycle
        Item {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Day and night cycle")
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Day begins:")

            QQC2.SpinBox {
                from: 0
                to: 23
                editable: true
                value: Math.floor(page.cfg_dayStart / 60)

                onValueModified: {
                    page.cfg_dayStart =
                        value * 60 + page.cfg_dayStart % 60
                }
            }

            QQC2.Label {
                text: ":"
            }

            QQC2.SpinBox {
                from: 0
                to: 59
                editable: true
                value: page.cfg_dayStart % 60

                onValueModified: {
                    page.cfg_dayStart =
                        Math.floor(page.cfg_dayStart / 60) * 60
                        + value
                }
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Night begins:")

            QQC2.SpinBox {
                from: 0
                to: 23
                editable: true
                value: Math.floor(page.cfg_nightStart / 60)

                onValueModified: {
                    page.cfg_nightStart =
                        value * 60 + page.cfg_nightStart % 60
                }
            }

            QQC2.Label {
                text: ":"
            }

            QQC2.SpinBox {
                from: 0
                to: 59
                editable: true
                value: page.cfg_nightStart % 60

                onValueModified: {
                    page.cfg_nightStart =
                        Math.floor(page.cfg_nightStart / 60) * 60
                        + value
                }
            }
        }

        QQC2.Label {
            visible: page.cfg_dayStart === page.cfg_nightStart
            text: i18n("Day and night have the same start time. The clock uses 06:00 and 18:00, and transition sounds are disabled until the times differ.")
            color: Kirigami.Theme.negativeTextColor
            wrapMode: Text.WordWrap
            Layout.maximumWidth: 350
        }

        QQC2.Label {
            text: i18n("These times also determine when transition sounds are played.")
            wrapMode: Text.WordWrap
            Layout.maximumWidth: 300
        }
    }
}
