import QtQuick 2.15
import QtQuick.Scene3D 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.3
import Qt3D.Core 2.15//Entity
import Qt3D.Render 2.15
import Qt3D.Extras 2.15
import QtQuick3D 1.15//Model

Item {
    Row {
        anchors.fill: parent
        Rectangle {
            id: controlsbg
            width: 200
            height: parent.height
            color: "#57afa8"
            property int durationValue: 2000
            Column {
                anchors.fill: parent
                anchors.leftMargin: 5
                anchors.topMargin: 5
                spacing: 10
                Rectangle {
                    id: xSlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: xSliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "X轴: "+ Math.round(sliderX.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderX
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -20
                        to: 20
                        stepSize: 1
                        Behavior on value {
                            NumberAnimation {
                                duration: controlsbg.durationValue
                                //加速到一半，然后减速
                                easing.type: Easing.InOutCubic
                            }
                        }
                    }
                }
                Rectangle {
                    id: ySlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: ySliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "Y轴: "+ Math.round(sliderY.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderY
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -20
                        to: 20
                        stepSize: 1
                        Behavior on value {
                            NumberAnimation {
                                duration: controlsbg.durationValue
                                easing.type: Easing.InOutCubic
                            }
                        }
                    }
                }
                Rectangle {
                    id: zSlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: zSliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "Z轴: "+ Math.round(sliderZ.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderZ
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -20
                        to: 20
                        stepSize: 1
                        Behavior on value {
                            NumberAnimation {
                                duration: controlsbg.durationValue
                                easing.type: Easing.InOutCubic
                            }
                        }
                    }
                }
                Rectangle {
                    id: dxSlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: dxSliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "X距离: "+ Math.round(sliderDx.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderDx
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -300
                        to: 300
                        stepSize: 1
                        Behavior on value {
                            NumberAnimation {
                                duration: controlsbg.durationValue
                                easing.type: Easing.InOutCubic
                            }
                        }
                    }
                }
                Rectangle {
                    id: dySlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: dySliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "Y距离: "+ Math.round(sliderDy.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderDy
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 600
                        from: 600
                        to: 1000
                        stepSize: 1
                        Behavior on value {
                            NumberAnimation {
                                duration: controlsbg.durationValue
                                easing.type: Easing.InOutCubic
                            }
                        }
                    }
                }
                Rectangle {
                    id: dzSlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: dzSliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "Z距离: "+ Math.round(sliderDz.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderDz
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -300
                        to: 300
                        stepSize: 1
                        Behavior on value {
                            NumberAnimation {
                                duration: controlsbg.durationValue
                                easing.type: Easing.InOutCubic
                            }
                        }
                    }
                }
                TextField {
                    id: axyzInput
                    width: 180
                    height: 40
                    placeholderText: "X轴　Y轴　Z轴"
                    inputMethodHints: Qt.ImhFormattedNumbersOnly
                    font.family: "Calibri"
                    font.pointSize: 10
                }
                TextField {
                    id: dxyzInput
                    width: 180
                    height: 40
                    placeholderText: "X距离　Y距离　Z距离"
                    inputMethodHints: Qt.ImhFormattedNumbersOnly
                    font.family: "Calibri"
                    font.pointSize: 10
                }
                Row{
                    Button {
                        id: apply
                        width: 90
                        height: 40
                        text: "Apply"
                        font.family: "Calibri"
                        font.pointSize: 12
                        onClicked: {
                            var axyzValues = axyzInput.text.trim().split(/\s+/);
                            if (axyzValues.length === 3) {
                                var x = parseFloat(axyzValues[0]);
                                var y = parseFloat(axyzValues[1]);
                                var z = parseFloat(axyzValues[2]);
                                if (!isNaN(x)) sliderX.value = x;
                                if (!isNaN(y)) sliderY.value = y;
                                if (!isNaN(z)) sliderZ.value = z;
                            }
                            var dxyzValues = dxyzInput.text.trim().split(/\s+/);
                            if (dxyzValues.length === 3) {
                                var dx = parseFloat(dxyzValues[0]);
                                var dy = parseFloat(dxyzValues[1]);
                                var dz = parseFloat(dxyzValues[2]);
                                if (!isNaN(dx)) sliderDx.value = dx;
                                if (!isNaN(dy)) sliderDy.value = dy;
                                if (!isNaN(dz)) sliderDz.value = dz;
                            }
                        }
                    }
                    Button {
                        id: reset
                        width: 90
                        height: 40
                        text: "Reset"
                        font.family: "Calibri"
                        font.pointSize: 12
                        onClicked: {
                            sliderX.value = 0;
                            sliderY.value = 0;
                            sliderZ.value = 0;
                            sliderDx.value = 0;
                            sliderDy.value = 600;
                            sliderDz.value = 0;
                            //                            axyzInput.text = "";
                            //                            dxyzInput.text = "";
                        }
                    }
                }
                Connection{
                    id: connection
                }
            }
        }
        Scene3D {
            id: rightScene3d
            width: parent.width - controlsbg.width - rightcontrolsbg.width
            height: parent.height
            focus: true
            aspects: ["input", "logic"]
            cameraAspectRatioMode: Scene3D.AutomaticAspectRatio

            RightSceneRoot {
                id: rightRoot
            }
        }
        Rectangle {
            id: rightcontrolsbg
            width: 200
            height: parent.height
            color: "#57afa8"
            Column {
                anchors.fill: parent
                anchors.leftMargin: 10
                anchors.topMargin: 5
                spacing: 10

                Rectangle {
                    id: pxSlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: pxSliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "x轴: "+ Math.round(sliderpX.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderpX
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -20
                        to: 20
                        stepSize: 1
                    }
                }
                Rectangle {
                    id: pySlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: pySliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "y轴: "+ Math.round(sliderpY.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderpY
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -20
                        to: 20
                        stepSize: 1
                    }
                }
                Rectangle {
                    id: pzSlider
                    width: 180
                    height: 60
                    color: "#2e8b57"
                    radius: 12
                    Text {
                        id: pzSliderText
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        text: "z轴: "+ Math.round(sliderpZ.value)
                        font.family: "Calibri"
                        color: "white"
                        font.pointSize: 13
                    }
                    Slider {
                        id: sliderpZ
                        anchors.fill: parent
                        anchors.topMargin: 30
                        anchors.rightMargin: 10
                        anchors.leftMargin: 10
                        handle.scale: 0.7
                        value: 0
                        from: -20
                        to: 20
                        stepSize: 1
                    }
                }

                ScrollView {
                    width: 180
                    height: 180
                    TextArea {
                        id: receiveText
                        placeholderText: "Receive"
                        readOnly: true
                        font.family: "Calibri"
                        font.pointSize: 10
                        wrapMode: TextArea.Wrap
                        background: Rectangle {
                            color: "white"
                        }
                    }
                }
                Connections {
                    target: serviceWidget
                    function onDataReceived(data){
                        receiveText.text = data;

                        var hexData = data.split(' ');
                        var positionHex = hexData.slice(3, 35).join('');
                        var speedHex = hexData.slice(35, 67).join('');
                        var torqueHex = hexData.slice(67, 99).join('');
                        var position = parseInt(positionHex, 16);
                        var speed = parseInt(speedHex, 16);
                        var torque = parseInt(torqueHex, 16);
                        lPosition.text = "轴位置: " + position;
                        lSpeed.text = "轴速度: " + speed;
                        lTorque.text = "轴扭矩: " + torque;
                       // AA 55 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 21 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 21 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 21 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 55 AA
                    }
                }
                Column{
                    id: send
                    ScrollView {
                        width: 180
                        height: 140
                        TextArea {
                            id: sendText
                            placeholderText: "Send"
                            font.family: "Calibri"
                            font.pointSize: 10
                            wrapMode: TextArea.Wrap
                            selectByMouse: true
                            background: Rectangle {
                                color: "white"
                            }
                        }
                    }
                    Button {
                        id: sendButton
                        width: 180
                        height: 40
                        text: "Send"
                        font.family: "Calibri"
                        font.pointSize: 12
                        onClicked: {
                            clientWidget.sendMessage(sendText.text);
                        }
                    }
                }
                Column{
                    id: readReceive
                    spacing: 10
                    Text {
                        id: lPosition
                        width: 180
                        text: "轴位置: "
                        font.family: "Calibri"
                        font.pointSize: 13
                    }
                    Text {
                        id: lSpeed
                        width: 180
                        text: "轴速度: "
                        font.family: "Calibri"
                        font.pointSize: 13
                    }
                    Text {
                        id: lTorque
                        width: 180
                        text: "轴扭矩: "
                        font.family: "Calibri"
                        font.pointSize: 13
                    }
                }
            }
        }
    }
}
