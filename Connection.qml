import QtQuick 2.1
import QtQuick.Controls 2.15

Column {
    spacing: 10
    Column {
        Row{
            TextField {
                id: ipInput
                width: 120
                height: 40
                placeholderText: "IP"
                inputMethodHints: Qt.ImhFormattedNumbersOnly
                font.family: "Calibri"
                font.pointSize: 10
            }
            TextField {
                id: portInput
                width: 60
                height: 40
                placeholderText: "Port"
                inputMethodHints: Qt.ImhFormattedNumbersOnly
                font.family: "Calibri"
                font.pointSize: 10
                text: "8000"
            }
        }
        Row{
            Button {
                id: connect
                width: 90
                height: 40
                text: "ON"
                font.family: "Calibri"
                font.pointSize: 12
                onClicked: {
                    clientWidget.connectToServer(ipInput.text, portInput.text)
                }
            }
            Button {
                id: disconnect
                width: 90
                height: 40
                text: "OFF"
                font.family: "Calibri"
                font.pointSize: 12
                onClicked: {
                    clientWidget.disconnectFromServer()
                }
            }
        }
        TextField {
            id: infoDisplay
            width: 180
            height: 40
            readOnly: true
            placeholderText: "ConnectedInfoDisplay"
            font.family: "Calibri"
            font.pointSize: 10
        }
        Connections {
            target: clientWidget
            function onConnectionStatusChanged(status) {
                infoDisplay.text = status
            }
        }
    }
    TextField {
        id: localIpDisplay
        width: 180
        height: 40
        readOnly: true
        font.family: "Calibri"
        font.pointSize: 10
        text: "Local:" + localIpAddress
        // 使文本可选择
        selectByMouse: true
    }
    TextField {
        id: otherIpDisplay
        width: 180
        height: 40
        readOnly: true
        placeholderText: "OtherIpDisplay"
        font.family: "Calibri"
        font.pointSize: 10
    }
    Connections {
        target: serviceWidget
        function onOtherIpAddressUpdated(ipAddress) {
            otherIpDisplay.text = ipAddress;
        }
    }
}
