#include "clientwidget.h"
#include <QDebug>

ClientWidget::ClientWidget(QWidget *parent)
    : QWidget{parent}
{
    tcpSocket=new QTcpSocket(this);
    connect(tcpSocket,&QTcpSocket::connected,[=]()
            {
                qDebug() << "已成功和服务器连接";
            });
}

void ClientWidget::connectToServer(const QString &ip, quint16 port)
{
    if(ip.isEmpty() || port == 0) {
        return;
    }
//    qDebug()<<"调用了连接函数"<<ip<<port;
    tcpSocket->connectToHost(ip, port);
    QString status = QString("ON:%1:%2").arg(ip).arg(port);
    emit connectionStatusChanged(status);
}

void ClientWidget::disconnectFromServer()
{
    if (nullptr == tcpSocket) {
        return;
    }
    tcpSocket->disconnectFromHost();
    tcpSocket->close();
    emit connectionStatusChanged("已断开连接");
}

void ClientWidget::sendMessage(const QString &message)
{
    if (tcpSocket != nullptr) {
        tcpSocket->write(message.toUtf8());
    }
}
