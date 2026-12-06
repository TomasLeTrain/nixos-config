pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import Quickshell.Networking
// import MaterialIcon

WrapperMouseArea {
    id: root

    Layout.alignment: Qt.AlignHCenter
    // Layout.fillWidth: true

    // acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
    // hoverEnabled: true
    //
    // onClicked: mouse => {
    //     if (mouse.button == Qt.LeftButton) {
    //         // item.activate();
    //     } else if (mouse.button == Qt.MiddleButton) {
    //         // item.secondaryActivate();
    //     } else if (mouse.button == Qt.RightButton) {
    //         // menuAnchor.open();
    //     }
    // }
    // onWheel: event => {
    //     event.accepted = true;
    //     const points = event.angleDelta.y / 120;
    //     modelData.scroll(points, false);
    // }

    property real wifi_enabled: Networking.wifiEnabled ? 1 : 0
    Behavior on network_connected {
        NumberAnimation {
            duration: 100
        }
    }

    property real network_connected: Networking.connectivity == 4 ? 1 : 0
    Behavior on network_connected {
        NumberAnimation {
            duration: 100
        }
    }

    property color wifiEnabledColor: ShellGlobals.interpolateColors(wifi_enabled, ShellGlobals.colors.red.lighter(1.5), ShellGlobals.colors.red)

    property color activeColor: ShellGlobals.interpolateColors(network_connected, wifiEnabledColor, ShellGlobals.colors.fg)

    // Text {
    //     color: activeColor
    //     // Layout.alignment: Qt.AlignHCenter
    //     // text: Networking.devices.values[0].toString()
    //     font.pointSize: 15
    //     // text: Networking.wifiEnabled ? "" : ""
    //     text:
    // }
    MaterialIcon {
        text: "network_wifi"
				font.pixelSize: 13
    }

    // IconImage {
    //     id: image
    //     // TODO: fix this?
    //     source: mouse_area.item.title != "dropbox" ? mouse_area.item.icon : "file:/home/tomas/.dropbox-dist/dropbox-lnx.x86_64-236.4.5918/images/hicolor/16x16/status/dropboxstatus-idle.png"
    //     visible: source != ""
    //     implicitSize: 22
    // }

    // QsMenuAnchor {
    //     id: menuAnchor
    //     menu: mouse_area.item.menu
    //
    //     anchor.window: mouse_area.QsWindow.window
    //     anchor.adjustment: PopupAdjustment.Flip
    //
    //     anchor.onAnchoring: {
    //         const window = mouse_area.QsWindow.window;
    //         const widgetRect = window.contentItem.mapFromItem(mouse_area, -22, -4, mouse_area.width, mouse_area.height);
    //         menuAnchor.anchor.rect = widgetRect;
    //     }
    // }
}

// Text {
// 	id: root
//   color:"white"
//   text:"wifi"
//
// 	// Repeater {
// 	// }
//
// 	// Connections {
// 	// 	target: Hyprland.workspaces
// 	//
// 	// 	function onObjectInsertedPost(workspace) {
// 	// 		root.workspaceAdded(workspace);
// 	// 	}
// 	// }
// 	//
// 	// Component.onCompleted: {
// 	// 	Hyprland.workspaces.values.forEach(workspace => {
// 	// 		root.workspaceAdded(workspace)
// 	// 	});
// 	// }
// }
