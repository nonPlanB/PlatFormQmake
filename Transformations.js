.pragma library//用于声明该文件是一个库(方便调用d)
var d1,d2,d3,d4,d5,d6;
function transformPP(b, p, m, ax, ay, az, dx, dy, dz) {
    // 创建齐次变换矩阵t
    var t = Qt.matrix4x4();
    t.rotate(az, Qt.vector3d(0, 0, 1));
    t.rotate(ay, Qt.vector3d(0, 1, 0));
    t.rotate(ax, Qt.vector3d(1, 0, 0));
    t.translate(dx, dy, dz);
    // P1初始位置
    var pp = Qt.vector4d(p.x, p.y, p.z, 1);
    // P1变换后的位置
    var c = t.times(pp);
    var p1 = c.toVector3d();
    m.translate(p1);
    // 计算b和p1之间的距离
    var d = Math.sqrt(Math.pow(b.x - p1.x, 2) + Math.pow(b.y - p1.y, 2) + Math.pow(b.z - p1.z, 2));
    // B1初始位置
    var a1 = b.minus(p1);
    var a2 = a1.normalized();
    var a3 = Qt.vector3d(0, 0, -1);
    var a4 = a2.plus(a3);
    var a5 = a4.normalized();
    m.rotate(180, a5);
    return d;
}

function transformBB(b, p, m, ax, ay, az, dx, dy, dz) {
    // 创建齐次变换矩阵t
    var t = Qt.matrix4x4();
    t.rotate(az, Qt.vector3d(0, 0, 1));
    t.rotate(ay, Qt.vector3d(0, 1, 0));
    t.rotate(ax, Qt.vector3d(1, 0, 0));
    t.translate(dx, dy, dz);
    // P1初始位置
    var pp = Qt.vector4d(p.x, p.y, p.z, 1);
    // P1变换后的位置
    var c = t.times(pp);
    var p1 = c.toVector3d();
    // B1初始位置
    var a1 = p1.minus(b);
    var a2 = a1.normalized();
    var a3 = Qt.vector3d(0, 0, -1);
    var a4 = a2.plus(a3);
    var a5 = a4.normalized();
    m.rotate(180, a5);
}
