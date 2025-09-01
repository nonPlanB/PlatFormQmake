import QtQuick 2.1
import Qt3D.Core 2.0
import Qt3D.Render 2.0
import Qt3D.Input 2.0
import Qt3D.Extras 2.0

Entity {
    id: rightSceneRoot
    Camera {
        id: camera
        projectionType: CameraLens.PerspectiveProjection
        fieldOfView: 65
        nearPlane: 0.1
        farPlane: 1000.0
//        position: Qt.vector3d(0.0, 10.0, 50.0)
        position: Qt.vector3d(60.0, 20.0, 0.0)
        viewCenter: Qt.vector3d(0.0, 0.0, 0.0)
        upVector: Qt.vector3d(0.0, 1.0, 0.0)
    }

    OrbitCameraController {
        camera: camera
        linearSpeed: 100 // 设置线性移动速度
        lookSpeed: 400   // 设置视角变换速度
    }
    //第一人称视角
   // FirstPersonCameraController {
   //     camera: camera
   //     linearSpeed: 100
   //     lookSpeed: 400
   // }

    ShadowMapLight {
        id: light
    }

    components: [
        ShadowMapFrameGraph {
            id: framegraph
            viewCamera: camera
            lightCamera: light.lightCamera
        },
        // Event Source will be set by the Qt3DQuickWindow
        InputSettings { }
    ]


    AdsEffect {
        id: shadowMapEffect

        shadowTexture: framegraph.shadowTexture
        light: light
    }

//    Timer {
//        id: updateTimer
//        interval: 1000  // 更新间隔时间（毫秒）
//        running: true
//        repeat: true
//        onTriggered: {
//            console.log("Camera position:", camera.position)
//        }
//    }


    B1 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    P1 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R11 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R12 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R21 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R22 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R31 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R32 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R41 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R42 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R51 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R52 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R61 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
    R62 {
        material: AdsMaterial {
            effect: shadowMapEffect
            diffuseColor: Qt.rgba(208/255, 147/255, 121/255, 1.0)
            shininess: 275
        }
    }
}
