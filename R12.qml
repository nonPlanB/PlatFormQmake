import Qt3D.Core 2.0
import Qt3D.Render 2.0
import "Transformations.js" as TS

Entity {
    id: r12
    property Material material

    Mesh {
        id: r12Mesh
        source: "assets/obj/R12.obj"
    }
    Transform {
        id:r12MeshTransform
        property real ax: sliderX.value
        property real ay: sliderY.value
        property real az: sliderZ.value
        property real dx: sliderDx.value
        property real dy: sliderDy.value
        property real dz: sliderDz.value
        matrix: {
            var m = Qt.matrix4x4();
            m.scale(0.03);
            var p = Qt.vector4d(150,0,600,1);
            var b = Qt.vector3d(300*1.732-70,-30,300+70*1.732);
            TS.d1 = TS.transformPP(b,p,m,ax,ay,az,dx,dy,dz);
            return m;
        }
    }

    components: [
        r12Mesh,
        r12MeshTransform,
        material
    ]
}
