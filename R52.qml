import Qt3D.Core 2.0
import Qt3D.Render 2.0
import "Transformations.js" as TS

Entity {
    property Material material

    Mesh {
        id: r52Mesh
        source: "assets/obj/R52.obj"
    }
    Transform {
        id:r52MeshTransform
        property real ax: sliderX.value
        property real ay: sliderY.value
        property real az: sliderZ.value
        property real dx: sliderDx.value
        property real dy: sliderDy.value
        property real dz: sliderDz.value
        matrix: {
            var m = Qt.matrix4x4();
            m.scale(0.03);
            var p = Qt.vector4d(-300*1.732-75,0,-300+75*1.732,1);
            var b = Qt.vector3d(-300*1.732-70,-30,300-70*1.732);
            TS.d5 = TS.transformPP(b, p, m, ax, ay, az, dx, dy, dz);
            return m;
        }
    }

    components: [
        r52Mesh,
        r52MeshTransform,
        material
    ]
}
