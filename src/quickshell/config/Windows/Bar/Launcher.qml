import qs as Root

BarButton {
    onClicked: () => {
        Root.State.closeAll();
        Root.State.windows.launcher.toggleWindow();
    }
    icon.name: Root.State.launcherIcon
    //isMutliColorIcon: true
}
