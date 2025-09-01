import Qt3D.Core 2.0
import Qt3D.Render 2.0
import "Transformations.js" as TS

Entity {
    property Material material

    Mesh {
        id: r31Mesh
        source: "assets/obj/R31.obj"
    }
    Transform {
        id:r31MeshTransform
        property real ax: sliderX.value
        property real ay: sliderY.value
        property real az: sliderZ.value
        property real dx: sliderDx.value
        property real dy: sliderDy.value
        property real dz: sliderDz.value
        matrix: {
            var m = Qt.matrix4x4();
            m.scale(0.03);
            m.translate(140,-30,-600);
            var p = Qt.vector4d(300*1.732-75,0,-300-75*1.732,1);
            var b = Qt.vector3d(140,-30,-600);
            TS.transformBB(b, p, m, ax, ay, az, dx, dy, dz);
            return m;
        }
    }

    components: [
        r31Mesh,
        r31MeshTransform,
        material
    ]
}
