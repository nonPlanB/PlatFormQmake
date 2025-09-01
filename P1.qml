import QtQuick 2.1 as QQ2
import Qt3D.Core 2.0
import Qt3D.Render 2.0
import QtQuick.Dialogs 1.3 // 导入 MessageDialog
import "Transformations.js" as TS
import QtQml 2.15
import Qt3D.Extras 2.15

Entity {
    property Material material
    property bool checkRange: true
    Mesh {
        id:p1Mesh
        source: "assets/obj/P1.obj"
    }
    Transform {
        id:p1MeshTransform
        property real ax: sliderX.value
        property real ay: sliderY.value
        property real az: sliderZ.value
        property real dx: sliderDx.value
        property real dy: sliderDy.value
        property real dz: sliderDz.value
        matrix: {
            var m = Qt.matrix4x4();
            m.scale(0.03);
            m.rotate(az,Qt.vector3d(0, 0, 1));
            m.rotate(ay,Qt.vector3d(0, 1, 0));
            m.rotate(ax,Qt.vector3d(1, 0, 0));
            m.translate(dx,dy,dz);
//            console.log("TS.d1:", TS.d1);
//            console.log("TS.d2:", TS.d2);
//            console.log("TS.d3:", TS.d3);
//            console.log("TS.d4:", TS.d4);
//            console.log("TS.d5:", TS.d5);
//            console.log("TS.d6:", TS.d6);
            // 检查值是否在范围内
            if (checkRange && (TS.d1 < 700 || TS.d1 > 1000 ||
                               TS.d2 < 700 || TS.d2 > 1000 ||
                               TS.d3 < 700 || TS.d3 > 1000 ||
                               TS.d4 < 700 || TS.d4 > 1000 ||
                               TS.d5 < 700 || TS.d5 > 1000 ||
                               TS.d6 < 700 || TS.d6 > 1000)) {
                // 弹出警告对话框
                warningDialog.open();
            }
            return m;
        }
    }


    components: [
        p1Mesh,
        p1MeshTransform,
        material
    ]
    MessageDialog {
        id: warningDialog
        modality: Qt.ApplicationModal
        width: 600
        height: 150
        title: "Warning"
        text: "伸缩杆超出了范围!"
        informativeText: "检测到1个或多个伸缩杆超出了规定的范围[700,1000]"
        standardButtons: StandardButton.Reset|StandardButton.Cancel
        icon: StandardIcon.Warning
        onReset: {
            sliderX.value = 0;
            sliderY.value = 0;
            sliderZ.value = 0;
            sliderDx.value = 0;
            sliderDy.value = 600;
            sliderDz.value = 0;
        }
        onRejected: {
            checkRange = false;
        }
    }
}
