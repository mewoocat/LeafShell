import QtQuick
import qs as Root
import qs.Services as Services

BarButton {
    onClicked: () => {
      Root.State.windows.activityCenter.toggleWindow()
    }
    text:  Services.DateTime.date + '  ' + Services.DateTime.time
}
