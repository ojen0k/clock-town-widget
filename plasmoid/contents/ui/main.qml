// SPDX-FileCopyrightText: 2026 ojen0k
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore

PlasmoidItem {
    id: root

    implicitWidth: 300
    implicitHeight: 300

    Layout.minimumWidth: 100
    Layout.minimumHeight: 100

    Plasmoid.backgroundHints: PlasmaCore.Types.NoBackground

    preferredRepresentation: fullRepresentation

    // General settings
    readonly property bool showTooltip:
        Plasmoid.configuration.showTooltip ?? true

    readonly property bool showDigitalClock:
        Plasmoid.configuration.showDigitalClock ?? false

    readonly property string timeFormat:
        Plasmoid.configuration.timeFormat || "24h"

    readonly property bool showSeconds:
        Plasmoid.configuration.showSeconds ?? true

    readonly property int dayStart:
        Plasmoid.configuration.dayStart ?? 360

    readonly property int nightStart:
        Plasmoid.configuration.nightStart ?? 1080

    // Clock properties
    property int hours: 0
    property int minutes: 0
    property int seconds: 0
    property int milliseconds: 0
    property date currentDate: new Date()

    // Sound settings
    readonly property bool soundEnabled:
        Plasmoid.configuration.soundEnabled ?? true

    readonly property string clockSoundFrequency:
        Plasmoid.configuration.clockSoundFrequency || "disabled"

    readonly property bool transitionBells:
        Plasmoid.configuration.transitionBells ?? false

    readonly property bool roosterSound:
        Plasmoid.configuration.roosterSound ?? false

    readonly property bool wolfSound:
        Plasmoid.configuration.wolfSound ?? false

    readonly property int soundVolume:
        Plasmoid.configuration.soundVolume ?? 50

    // Appearance settings
    readonly property string clockStyle:
        Plasmoid.configuration.clockStyle || "classic"

    readonly property int clockOpacity:
        Plasmoid.configuration.clockOpacity ?? 100

    readonly property string assetsPath:
        "../img/" + clockStyle + "/"

    // Digital clock appearance
    readonly property int digitalClockSize:
        Plasmoid.configuration.digitalClockSize ?? 100

    readonly property string digitalClockPosition:
        Plasmoid.configuration.digitalClockPosition || "bottom"

    readonly property string digitalClockColor:
        Plasmoid.configuration.digitalClockColor || "#ffffff"

    readonly property bool digitalClockBackground:
        Plasmoid.configuration.digitalClockBackground ?? true

    readonly property int digitalClockBackgroundOpacity:
        Plasmoid.configuration.digitalClockBackgroundOpacity ?? 80

    // Animation settings
    readonly property string movementMode:
        Plasmoid.configuration.movementMode || "mechanical"

    readonly property string hourMovementMode:
        Plasmoid.configuration.hourMovementMode || "mechanical"

    readonly property int animationDuration:
        Plasmoid.configuration.animationDuration ?? 500

    property bool clockInitialized: false

    readonly property int currentMinuteOfDay:
        hours * 60 + minutes

    readonly property bool isDay: {
        const current = currentMinuteOfDay

        if (dayStart === nightStart) {
            return current >= 360 && current < 1080
        }

        if (dayStart < nightStart) {
            return current >= dayStart && current < nightStart
        }

        return current >= dayStart || current < nightStart
    }

    readonly property string formattedTime: {
        if (timeFormat === "12h") {
            return Qt.formatTime(
                currentDate,
                showSeconds ? "hh:mm:ss AP" : "hh:mm AP"
            )
        }

        return Qt.formatTime(
            currentDate,
            showSeconds ? "HH:mm:ss" : "HH:mm"
        )
    }

    readonly property real minuteRotation:
        movementMode === "smooth"
            ? (minutes + seconds / 60
               + milliseconds / 60000) * 6
            : minutes * 6

    readonly property real hourRotation:
        hourMovementMode === "smooth"
            ? ((hours % 12) + minutes / 60
               + seconds / 3600
               + milliseconds / 3600000) * 30
            : (hours % 12) * 30

    // Get current system time
    function updateTime() {
        const now = new Date()

        currentDate = now
        hours = now.getHours()
        minutes = now.getMinutes()
        seconds = now.getSeconds()
        milliseconds = now.getMilliseconds()

        soundController.processTime(now)
    }

    // Initialize clock
    Component.onCompleted: {
        updateTime()
        clockInitialized = true
    }

    SoundController {
        id: soundController

        soundEnabled: root.soundEnabled

        clockSoundFrequency: root.clockSoundFrequency
        transitionBells: root.transitionBells
        roosterSound: root.roosterSound
        wolfSound: root.wolfSound

        volume: root.soundVolume / 100

        clockSoundPath:
            Plasmoid.configuration.clockSoundPath || ""

        bellSoundPath:
            Plasmoid.configuration.bellSoundPath || ""

        roosterSoundPath:
            Plasmoid.configuration.roosterSoundPath || ""

        wolfSoundPath:
            Plasmoid.configuration.wolfSoundPath || ""

        dayStart: root.dayStart
        nightStart: root.nightStart
    }

    // Update system time
    Timer {
        interval:
            root.movementMode === "smooth"
                || root.hourMovementMode === "smooth"
                ? 100
                : 250

        running: true
        repeat: true

        onTriggered: root.updateTime()
    }

    fullRepresentation: Item {

        Item {
            id: clock

            width: Math.min(parent.width, parent.height)
            height: width

            anchors.centerIn: parent

            opacity: root.clockOpacity / 100
            layer.enabled: root.clockOpacity < 100

            // Rotating hour assembly
            Item {
                id: hourAssembly

                anchors.fill: parent

                rotation: root.hourRotation
                transformOrigin: Item.Center

                Behavior on rotation {
                    enabled:
                        root.clockInitialized
                        && root.hourMovementMode !== "instant"

                    RotationAnimation {
                        duration:
                            root.hourMovementMode === "smooth"
                                ? 100
                                : root.animationDuration

                        direction: RotationAnimation.Shortest

                        easing.type:
                            root.hourMovementMode === "smooth"
                                ? Easing.Linear
                                : Easing.InOutCubic
                    }
                }

                // Hour dial
                Image {
                    id: hourDial
                    anchors.fill: parent
                    source: root.assetsPath + "hour_dial.svg"
                }

                // Day indicator
                Image {
                    id: dayIcon
                    anchors.fill: parent
                    source: root.assetsPath + "day_icon.svg"
                    visible: root.isDay
                }

                // Night indicator
                Image {
                    id: nightIcon
                    anchors.fill: parent
                    source: root.assetsPath + "night_icon.svg"
                    visible: !root.isDay
                }
            }

            // Fixed center cap
            Image {
                id: centerCap
                anchors.fill: parent
                source: root.assetsPath + "center_cap.svg"
            }

            // Rotating minute ring
            Image {
                id: minuteRing
                anchors.fill: parent
                source: root.assetsPath + "minute_ring.svg"

                rotation: root.minuteRotation
                transformOrigin: Item.Center

                Behavior on rotation {
                    enabled: root.clockInitialized
                             && root.movementMode !== "instant"

                    RotationAnimation {
                        duration: root.movementMode === "smooth"
                                  ? 100
                                  : root.animationDuration

                        direction: RotationAnimation.Shortest

                        easing.type: root.movementMode === "smooth"
                                     ? Easing.Linear
                                     : Easing.InOutCubic
                    }
                }
            }

            // Fixed top pointer
            Image {
                id: topPointer
                anchors.fill: parent
                source: root.assetsPath + "top_pointer.svg"
            }

            // Optional digital clock
            Rectangle {
                id: digitalClock

                visible: root.showDigitalClock

                anchors.horizontalCenter: parent.horizontalCenter

                y: {
                    switch (root.digitalClockPosition) {
                        case "top":
                            return parent.height * 0.12

                        case "center":
                            return (parent.height - height) / 2

                        default:
                            return parent.height
                                - height
                                - parent.height * 0.12
                    }
                }

                width: digitalTime.implicitWidth + clock.width * 0.05
                height: digitalTime.implicitHeight + clock.width * 0.025

                radius: clock.width * 0.015

                color: root.digitalClockBackground
                    ? Qt.rgba(
                        0.09,
                        0.09,
                        0.09,
                        root.digitalClockBackgroundOpacity / 100
                    )
                    : "transparent"

                Text {
                    id: digitalTime

                    anchors.centerIn: parent

                    text: root.formattedTime

                    color: root.digitalClockColor

                    font.pixelSize: Math.max(
                        8,
                        clock.width * 0.055
                            * root.digitalClockSize / 100
                    )

                    font.bold: true
                }
            }


            // Clock tooltip
            PlasmaCore.ToolTipArea {
                id: clockTooltip

                anchors.fill: parent
                active: root.showTooltip

                icon: root.isDay ? "weather-clear" : "weather-clear-night"

                mainText: root.formattedTime

                subText: Qt.formatDate(root.currentDate, "dddd, dd MMMM yyyy")
                        + "\n"
                        + (root.isDay ? "Dawn of the Day" : "Night of the Day")

                interactive: false
            }
        }
    }
}
