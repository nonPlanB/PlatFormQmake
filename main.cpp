//#include <QGuiApplication>
#include <QQuickView>
#include <QOpenGLContext>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "servicewidget.h"
#include "clientwidget.h"
#include <QApplication>
#include <QNetworkInterface>
//获取自身ip
QString getLocalIpAddress() {
    foreach (const QHostAddress &address, QNetworkInterface::allAddresses()) {
        if (address.protocol() == QAbstractSocket::IPv4Protocol && address != QHostAddress(QHostAddress::LocalHost)) {
            return address.toString();
        }
    }
    return QString();
}

//OpenGL兼容
void setSurfaceFormat()
{
    QSurfaceFormat format;
#ifdef QT_OPENGL_ES_2
    format.setRenderableType(QSurfaceFormat::OpenGLES);
#else
    if (QOpenGLContext::openGLModuleType() == QOpenGLContext::LibGL) {
        format.setVersion(4, 3);
        format.setProfile(QSurfaceFormat::CoreProfile);
    }
#endif
    format.setDepthBufferSize(24);
    format.setSamples(4);
    format.setStencilBufferSize(8);
    QSurfaceFormat::setDefaultFormat(format);
}

int main(int argc, char **argv)
{
    QApplication app(argc, argv);

    setSurfaceFormat();

    QQuickView view;
    view.resize(1600, 900);
    view.setResizeMode(QQuickView::SizeRootObjectToView);

    ServiceWidget sw;
    ClientWidget cw;
    //暴露给qml（一定在setSource之前）
    view.engine()->rootContext()->setContextProperty("serviceWidget", &sw);
    view.engine()->rootContext()->setContextProperty("clientWidget", &cw);
    view.engine()->rootContext()->setContextProperty("localIpAddress", getLocalIpAddress());

    view.setSource(QUrl("qrc:/main.qml"));
    view.show();
    return app.exec();
}
