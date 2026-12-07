pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import Quickshell.Networking

WrapperMouseArea {
    id: root

    Layout.alignment: Qt.AlignHCenter

    property real network_connected: Networking.connectivity == 4 ? 1 : 0
    Behavior on network_connected {
        NumberAnimation {
            duration: 100
        }
    }

    property color activeColor: ShellGlobals.interpolateColors(network_connected, ShellGlobals.colors.red, ShellGlobals.colors.fg)

    MaterialIcon {
        color: root.activeColor
        text: Networking.wifiEnabled ? (Networking.connectivity == 4 ? "signal_wifi_4_bar" : "signal_wifi_0_bar") : "wifi_off"
        font.pixelSize: 20
    }
}
