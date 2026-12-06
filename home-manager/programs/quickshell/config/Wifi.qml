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

    // Text {
    //     property real fill: 0
    //     font.family: "Material Symbols Rounded"
    //     color: root.activeColor
    //     // Layout.alignment: Qt.AlignHCenter
    //     // font.pointSize: 12
    //     // text: Networking.wifiEnabled ? "" : "! !"
    //     font.pixelSize: 13
    //     text: "signal_wifi_0_bar"
    // }

    MaterialIcon {
        text: "signal_wifi_0_bar"
        font.pixelSize: 13
    }
}
