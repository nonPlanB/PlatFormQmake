import Qt3D.Core 2.0
import Qt3D.Render 2.0

Entity {
    property Material material

    Mesh {
        id: b1Mesh
        source: "assets/obj/B1.obj"
    }
    Transform {
        id:b1MeshTransform
        property real ax: sliderX.value
        property real ay: sliderY.value
        property real az: sliderZ.value
        property real dx: sliderDx.value
        property real dy: sliderDy.value
        property real dz: sliderDz.value
        matrix: {
            var m = Qt.matrix4x4();
            m.scale(0.03);
            return m;
        }
    }

    components: [
        b1Mesh,
        b1MeshTransform,
        material
    ]
}
