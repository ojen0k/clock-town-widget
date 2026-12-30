import QtQuick
import org.kde.plasma.configuration

ConfigModel {

    ConfigCategory {
        name: i18n("Appearance")
        icon: "preferences-desktop-theme"
        source: "configAppearance.qml"
    }

    ConfigCategory {
        name: i18n("Animation")
        icon: "preferences-desktop-effects"
        source: "configAnimation.qml"
    }

    ConfigCategory {
        name: i18n("General")
        icon: "preferences-system"
        source: "configGeneral.qml"
    }

    ConfigCategory {
        name: i18n("Sound")
        icon: "preferences-desktop-sound"
        source: "configSound.qml"
    }

}
