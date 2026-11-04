pragma ComponentBehavior: Bound
import Quickshell
import Quickshell.Widgets
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

import qs.services

ClippingRectangle {
    id: listRec
    color: "#44111111"
    radius: 12
    signal clicked
    required property real delegateHeight
    required property real fontSize
    implicitHeight: userList.contentHeight + 20
    border {
        color: "#33967373"
        width: 1
    }
    focus: true
    onActiveFocusChanged: {
        if (activeFocus) {
            userList.forceActiveFocus();
        }
    }
    ListView {
        id: userList
        anchors.fill: parent
        model: Users.userModel
        anchors.margins: 10
        spacing: 8
        keyNavigationEnabled: true
        highlightFollowsCurrentItem: true
        Keys.onReturnPressed: event => {
            if (currentItem) {
                currentItem.triggerAction();
            }
        }
        Keys.onEnterPressed: event => {
            if (currentItem) {
                currentItem.triggerAction();
            }
        }
        boundsBehavior: Flickable.StopAtBounds
        delegate: Rectangle {
            id: userRec
            required property string nameRole
            property string username: ""
            color: userRec.isSelected ? "#66010101" : "transparent"
            function triggerAction() {
                listRec.clicked();
                Greeterd.createSession(userRec.nameRole);
            }

            readonly property bool isSelected: area.containsMouse || ListView.isCurrentItem
            Behavior on color {
                ColorAnimation {
                    duration: 200
                }
            }
            border {
                color: userRec.isSelected ? "#33967373" : "transparent"
                Behavior on color {
                    ColorAnimation {
                        duration: 200
                    }
                }
                width: 1
            }
            radius: 12
            width: userList.width
            height: listRec.delegateHeight
            Process {
                running: true
                command: ["sh", "-c", `getent passwd ${userRec.nameRole} | cut -d: -f5 | cut -d, -f1`]
                stdout: StdioCollector {
                    onStreamFinished: userRec.username = this.text.trim() || userRec.nameRole
                }
            }
            Text {
                text: userRec.username
                anchors.centerIn: parent
                color: userRec.isSelected ? "#960000" : "#967373"
                Behavior on color {
                    ColorAnimation {
                        duration: 200
                    }
                }
                font.pixelSize: listRec.fontSize
            }
            MouseArea {
                id: area
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                anchors.fill: parent
                onContainsMouseChanged: {
                    if (containsMouse) {
                        userList.currentIndex = index;
                    }
                }
                onClicked: userRec.triggerAction()
            }
        }
    }
}
