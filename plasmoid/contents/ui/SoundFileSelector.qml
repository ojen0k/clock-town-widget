// SPDX-FileCopyrightText: 2026 ojen0k
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import QtQuick.Dialogs
import QtMultimedia

RowLayout {
    id: selector

    property string filePath: ""
    property real volume: 0.5

    readonly property bool loadError:
        filePath !== "" && previewSound.status === SoundEffect.Error

    // Audio player
    SoundEffect {
        id: previewSound

        source: selector.filePath
        volume: selector.volume
        loops: 1
    }

    // File selector
    FileDialog {
        id: fileDialog

        title: i18n("Select a sound file")
        fileMode: FileDialog.OpenFile

        nameFilters: [
            i18n("WAV audio files (*.wav)")
        ]

        onAccepted: {
            previewSound.stop()
            selector.filePath = selectedFile.toString()
        }
    }

    // Selected file
    QQC2.TextField {
        Layout.fillWidth: true
        Layout.preferredWidth: 180

        readOnly: true

        placeholderText: i18n("No file selected")

        text: selector.filePath === ""
            ? ""
            : selector.loadError
                ? i18n("Unable to load sound file")
                : decodeURIComponent(
                    selector.filePath.split("/").pop()
                )

        QQC2.ToolTip.visible: hovered
            && selector.filePath !== ""

        QQC2.ToolTip.text: selector.loadError
            ? i18n("Unable to load sound file. Select a valid WAV file again.\n%1", selector.filePath)
            : selector.filePath
    }

    // Browse button
    QQC2.Button {
        icon.name: "document-open"

        onClicked: {
            fileDialog.open()
        }

        QQC2.ToolTip.visible: hovered
        QQC2.ToolTip.text: i18n("Select sound")
    }

    // Play / stop button
    QQC2.Button {
        icon.name: selector.loadError
            ? "dialog-warning"
            : previewSound.playing
                ? "media-playback-stop"
                : "media-playback-start"

        enabled: previewSound.status === SoundEffect.Ready

        onClicked: {
            if (previewSound.playing) {
                previewSound.stop()
            } else {
                previewSound.play()
            }
        }

        QQC2.ToolTip.visible: hovered
        QQC2.ToolTip.text: previewSound.playing
            ? i18n("Stop preview")
            : i18n("Preview sound")
    }

    // Clear button
    QQC2.Button {
        icon.name: "edit-clear"

        enabled: selector.filePath !== ""

        onClicked: {
            previewSound.stop()
            selector.filePath = ""
        }

        QQC2.ToolTip.visible: hovered
        QQC2.ToolTip.text: i18n("Clear sound")
    }
}
