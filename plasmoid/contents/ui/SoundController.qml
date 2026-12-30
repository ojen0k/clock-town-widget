// SPDX-FileCopyrightText: 2026 ojen0k
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtMultimedia

Item {
    id: controller

    // Sound settings
    property bool soundEnabled: true
    property string clockSoundFrequency: "disabled"
    property bool transitionBells: false
    property bool roosterSound: false
    property bool wolfSound: false

    property real volume: 0.5

    // Audio files
    property string clockSoundPath: ""
    property string bellSoundPath: ""
    property string roosterSoundPath: ""
    property string wolfSoundPath: ""

    // Transition settings
    property int dayStart: 360
    property int nightStart: 1080

    // Internal state
    property double lastProcessedSecond: -1

    // Sound players
    SoundEffect {
        id: clockPlayer
        source: controller.clockSoundPath
        volume: controller.volume
        loops: 1
    }

    SoundEffect {
        id: bellPlayer
        source: controller.bellSoundPath
        volume: controller.volume
        loops: 1
    }

    SoundEffect {
        id: roosterPlayer
        source: controller.roosterSoundPath
        volume: controller.volume
        loops: 1
    }

    SoundEffect {
        id: wolfPlayer
        source: controller.wolfSoundPath
        volume: controller.volume
        loops: 1
    }

    // Playback helpers
    function playSound(player) {
        if (controller.soundEnabled
            && player.status === SoundEffect.Ready) {

            player.play()
            return true
        }

        return false
    }

    function stopAllSounds() {
        clockPlayer.stop()
        bellPlayer.stop()
        roosterPlayer.stop()
        wolfPlayer.stop()
    }

    onSoundEnabledChanged: {
        if (!soundEnabled) {
            stopAllSounds()
        }
    }

    // Calculate seconds until a transition
    function secondsUntil(target, current) {
        return (target - current + 86400) % 86400
    }

    // Process clock events
    function processTime(now) {
        const epochSecond = Math.floor(now.getTime() / 1000)
        const previousSecond = lastProcessedSecond

        // Prevent repeated processing
        if (epochSecond === previousSecond) {
            return
        }

        lastProcessedSecond = epochSecond

        // Ignore startup and clock adjustments
        if (previousSecond === -1
            || epochSecond < previousSecond) {
            return
        }

        // Ignore old events after suspension
        if (epochSecond - previousSecond > 3) {
            return
        }

        if (!soundEnabled) {
            return
        }

        // Check every second crossed by the timer
        for (let second = previousSecond + 1;
            second <= epochSecond; second++) {

            const eventTime = new Date(second * 1000)

            processSecond(eventTime)
        }
    }

    function processSecond(now) {
        const currentSecond =
            now.getHours() * 3600
            + now.getMinutes() * 60
            + now.getSeconds()

        const daySecond = dayStart * 60
        const nightSecond = nightStart * 60

        const untilDay =
            secondsUntil(daySecond, currentSecond)

        const untilNight =
            secondsUntil(nightSecond, currentSecond)

        // Invalid schedules retain the visual fallback but never trigger transition audio.
        const validCycle = dayStart !== nightStart

        // Day transition
        if (validCycle && untilDay === 0 && roosterSound) {
            if (playSound(roosterPlayer)) {
                return
            }
        }

        // Night transition
        if (validCycle && untilNight === 0 && wolfSound) {
            if (playSound(wolfPlayer)) {
                return
            }
        }

        // Warning bells
        if (validCycle && transitionBells) {
            const bellTimes = [30, 20, 10]

            if (bellTimes.includes(untilDay)
                    || bellTimes.includes(untilNight)) {
                if (playSound(bellPlayer)) {
                    return
                }
            }
        }

        // Clock movement sound
        if (now.getSeconds() === 0) {
            if (clockSoundFrequency === "minute") {
                playSound(clockPlayer)

            } else if (clockSoundFrequency === "hourly"
                    && now.getMinutes() === 0) {
                playSound(clockPlayer)
            }
        }
    }
}
