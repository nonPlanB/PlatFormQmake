#ifndef CLIENTWIDGET_H
#define CLIENTWIDGET_H

#include <QWidget>
#include<QTcpSocket>

class ClientWidget : public QWidget
{
    Q_OBJECT

public:
    explicit ClientWidget(QWidget *parent = nullptr);

    Q_INVOKABLE void connectToServer(const QString &ip, quint16 port);
    Q_INVOKABLE void disconnectFromServer();

public slots:
    void sendMessage(const QString &message);

signals:
    void connectionStatusChanged(const QString &status);

private:
    QTcpSocket *tcpSocket;
};

#endif // CLIENTWIDGET_H
