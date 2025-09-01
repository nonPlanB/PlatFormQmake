#include "servicewidget.h"

ServiceWidget::ServiceWidget(QWidget *parent)
    : QWidget{parent}
{
    tcpServer=new QTcpServer(this);
    //监听端口
    tcpServer->listen(QHostAddress::Any,8080);
    connect(tcpServer,&QTcpServer::newConnection,[=]()
            {
                tcpSocket=tcpServer->nextPendingConnection();
                QString ip=tcpSocket->peerAddress().toString();
                quint16 port=tcpSocket->peerPort();

                QString temp=QString("%1:%2").arg(ip).arg(port);
                emit otherIpAddressUpdated(temp);

                connect(tcpSocket,&QTcpSocket::readyRead,[=]()
                        {
                            QByteArray array=tcpSocket->readAll();
                            emit dataReceived(QString(array));
                        });
                connect(tcpSocket, &QTcpSocket::disconnected, [=]()
                        {
                            emit otherIpAddressUpdated("外部已断开连接");
                            tcpSocket->deleteLater();
                        });
            });
}
