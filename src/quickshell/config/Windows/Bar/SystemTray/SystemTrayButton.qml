pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.Components.Shared as Shared
import qs.Components.Controls as Ctrls
import qs as Root
import "../"

BarButton {
    id: root
    required property SystemTrayItem systemTrayItem
    // NOTE:
    // Need to use an IconImage to instead of the default Button contentItem in order to render the icon sources
    // Also needs to be wrapped in an item since the size of the contentItem is determined by the geometry of the
    // control but we want to force the icon size.
    contentItem: Item {
        IconImage {
            anchors.centerIn: parent
            implicitSize: 18
            source: root.systemTrayItem?.icon ?? Qt.url("")
        }
    }
    leftPadding: 14
    rightPadding: 14
    inset: 0
    topInset: 6
    bottomInset: 6
    //implicitHeight: root.background.height - root.topInset - root.bottomInset
    
    //isMultiColorIcon: true
    onClicked: systemTrayItem.activate
    ContextMenu.onRequested: () => popupWindow.visible = true

    function closeAll() {
      trayPopup.visible = false
    }

    property TrayPopupWindow popupWindow: TrayPopupWindow {
        id: trayPopup
        menuHandle: root.systemTrayItem.menu
        parentButton: root
        systemTrayButton: root
        
        anchor {
            // Only window or item should be set at a time, otherwise a crash can occur
            item: root
            edges: Edges.Bottom | Edges.Right
            gravity: Edges.Bottom | Edges.Left
        }
    }
}
