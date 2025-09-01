#ifndef SERVICEWIDGET_H
#define SERVICEWIDGET_H

#include <QWidget>
#include<QTcpServer>
#include<QTcpSocket>

class ServiceWidget : public QWidget
{
    Q_OBJECT

public:
    ServiceWidget(QWidget *parent = nullptr);

private:
    QTcpServer *tcpServer;
    QTcpSocket *tcpSocket;
signals:
    void otherIpAddressUpdated(const QString &ipAddress);
    void dataReceived(const QString &data);

};
#endif // SERVICEWIDGET_H
